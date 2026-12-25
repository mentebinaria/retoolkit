; Copyright 2021-2026 Fernando Mercês
;
; Licensed under the Apache License, Version 2.0 (the "License");
; you may not use this file except in compliance with the License.
; You may obtain a copy of the License at
;
;    http://www.apache.org/licenses/LICENSE-2.0

; Unless required by applicable law or agreed to in writing, software
; distributed under the License is distributed on an "AS IS" BASIS,
; WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
; See the License for the specific language governing permissions and
; limitations under the License.

; v3.13.17 (embeddable package, built with build_scripts/build_python_package.ps1)
; https://www.python.org/downloads/windows/

[Components]
Name: "programming\python"; Description: "Python 3"; Types: full;

[Files]
Source: "{#MySrcDir}\programming\python\*"; Excludes: "\Scripts\*.exe"; DestDir: "{app}\programming\python"; Components: programming\python or cobaltstrike\1768 or ole\oledump or pdf\pdfid or pdf\pdfparser; Flags: ignoreversion recursesubdirs createallsubdirs
; The .exe launchers in python\Scripts hardcode the build machine path, so we ship .cmd files instead
Source: "programming\cmd\python\*.cmd"; DestDir: "{app}\bin"; Components: "programming\python"; Flags: ignoreversion
