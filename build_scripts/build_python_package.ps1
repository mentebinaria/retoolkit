# This should be run under Windows

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

# 3.13: last series with a Windows wheel for yara-python (malduck dependency)
$Ver = '3.13.17'
$Tag = '313'
$Out = "$PWD\python-win64"
$Py  = "$Out\python.exe"

# capstone 4.0.2 and unicorn 2.0.1 (required by dumpulator) import
# pkg_resources, missing from current setuptools. Do NOT remove the limit.
$Setuptools = 'setuptools<82'

$Libs = 'autoit-ripper', 'dumpulator', 'lief', 'malduck', 'oletools', 'pefile',
        'pywin32', 'requests', 'XLMMacroDeobfuscator', 'frida-tools'

# Only available as source on PyPI (pure Python, no compiler needed)
$Sdists = 'dumpulator,win-unicode-console'

if (Test-Path $Out) { Remove-Item $Out -Recurse -Force }

# Python embeddable
Invoke-WebRequest "https://www.python.org/ftp/python/$Ver/python-$Ver-embed-amd64.zip" -OutFile embed.zip
Expand-Archive embed.zip $Out -Force
New-Item -ItemType Directory "$Out\app" | Out-Null

# enable site-packages and add app\ to sys.path
$Pth = "$Out\python$Tag._pth"
$Lines = @((Get-Content $Pth) -replace '^#import site', 'import site') + 'app'
$Lines | Set-Content $Pth -Encoding ascii

# pip
Invoke-WebRequest https://bootstrap.pypa.io/get-pip.py -OutFile get-pip.py
& $Py get-pip.py --no-warn-script-location
if ($LASTEXITCODE) { throw 'get-pip failed' }

# build backend, installed first because of --no-build-isolation
& $Py -m pip install --no-cache-dir '--only-binary=:all:' $Setuptools wheel
if ($LASTEXITCODE) { throw 'setuptools install failed' }

# The ._pth file makes Python ignore PYTHONPATH, which pip build isolation relies on
& $Py -m pip install --no-cache-dir --no-warn-script-location --no-build-isolation `
    '--only-binary=:all:' "--no-binary=$Sdists" $Setuptools $Libs
if ($LASTEXITCODE) { throw 'pip install failed' }

& $Py -m pip check
if ($LASTEXITCODE) { throw 'conflicting dependencies' }

$Test = 'import autoit_ripper, capstone, unicorn, dumpulator, lief, malduck, ' +
        'oletools.olevba, pefile, win32api, requests, ' +
        'XLMMacroDeobfuscator.deobfuscator, frida, frida_tools, yara'
& $Py -W ignore -c $Test
if ($LASTEXITCODE) { throw 'import test failed' }

# exact versions, to reproduce the build later
& $Py -m pip freeze --all | Set-Content "$Out\requirements.lock.txt" -Encoding ascii

# Compress-Archive $Out python-win64.zip -Force
# Write-Host 'OK: python-win64.zip'