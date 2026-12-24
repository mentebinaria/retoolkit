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

; Documentation folder
[Files]
Source: "{#MySrcDir}\documentation\*"; DestDir: "{app}\Documentation"; Flags: ignoreversion recursesubdirs createallsubdirs

; Generic documents/links
[Icons]
Name: "{app}\sendto+\sendto\Documentation\Aprendendo Assembly"; Filename: "https://mentebinaria.gitbook.io/assembly"
Name: "{app}\sendto+\sendto\Documentation\Disable Windows Defender"; Filename: "https://www.sordum.org/9480/defender-control-v2-1/"
Name: "{app}\sendto+\sendto\Documentation\ELF Format"; Filename: "{app}\documentation\elf.pdf"
Name: "{app}\sendto+\sendto\Documentation\FLARE Learning Hub"; Filename: "https://github.com/mandiant/flare-learning-hub"
Name: "{app}\sendto+\sendto\Documentation\Fundamentos de Engenharia Reversa"; Filename: "https://mentebinaria.gitbook.io/engenharia-reversa"
Name: "{app}\sendto+\sendto\Documentation\hasherezade's Windows Malware Analysis training (volume 1)"; Filename: "https://github.com/hasherezade/malware_training_vol1"
Name: "{app}\sendto+\sendto\Documentation\Linux kernel system calls"; Filename: "https://gpages.juszkiewicz.com.pl/syscalls-table/syscalls.html"
Name: "{app}\sendto+\sendto\Documentation\MALWAREUNICORN Workshops"; Filename: "https://malwareunicorn.org/#/workshops"
Name: "{app}\sendto+\sendto\Documentation\PC Assembly Language"; Filename: "{app}\documentation\pcasm-book.pdf"
Name: "{app}\sendto+\sendto\Documentation\PE Format"; Filename: "https://learn.microsoft.com/en-us/windows/win32/debug/pe-format"
Name: "{app}\sendto+\sendto\Documentation\PE-COFF Specification"; Filename: "{app}\documentation\pecoff.pdf"
Name: "{app}\sendto+\sendto\Documentation\retoolkit"; Filename: "https://github.com/mentebinaria/retoolkit/wiki"
Name: "{app}\sendto+\sendto\Documentation\Reverse Engineering For Everyone"; Filename: "{app}\documentation\reversing-for-everyone.pdf"
Name: "{app}\sendto+\sendto\Documentation\syscalls"; Filename: "https://syscalls.w3challs.com"
Name: "{app}\sendto+\sendto\Documentation\VMware Hardened VM detection mitigation loader"; Filename: "https://github.com/hzqst/VmwareHardenedLoader"

; ./network/echomirage/EchoMirage.chm
; ./hexeditors/rehex/rehex.chm
; ./systeminformation/winobjex64/WinObjEx64.chm
; ./delphi/idr/idr.chm
; ./documentation/multiasm.chm
; ./programming/winpython/python/Lib/site-packages/PyWin32.chm
; ./network/fakenet/defaultFiles/FakeNet.pdf
; ./pe/winapisearch/WinApiSearch_manual.pdf
; ./autoit/exe2aut/Exe2Aut.pdf
; ./autoit/myAutToExe/MyAut2Exe.pdf
; ./documentation/ScyllaHide.pdf
