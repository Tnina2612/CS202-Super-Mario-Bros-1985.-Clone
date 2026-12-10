; Inno Setup script for Mario CS202 (https://jrsoftware.org/isinfo.php)
;
; Build the game first (Release, static runtime recommended):
;   cmake -B build-release -G "MinGW Makefiles" -DCMAKE_BUILD_TYPE=Release ^
;         -DCMAKE_EXE_LINKER_FLAGS="-static -static-libgcc -static-libstdc++"
;   cmake --build build-release
; Then compile the installer from the repo root:
;   ISCC.exe /DBuildDir=..\build-release installer\mario.iss
; Output: installer\Output\Mario-CS202-Setup-<version>.exe

#define AppName      "Mario CS202"
#define AppVersion   "1.0.1"
#define AppPublisher "CS202 Project Team"
#define AppURL       "https://github.com/Tnina2612/CS202-Super-Mario-Bros-1985.-Clone"
#define AppExe       "Mario.exe"

; Folder containing the built Mario.exe (relative to this script)
#ifndef BuildDir
  #define BuildDir "..\build"
#endif

[Setup]
AppId={{8C3F7B2E-4D1A-4E6B-9A57-2F1C0D9E5B31}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}/issues
; Per-user install (%LocalAppData%\Programs) so the game can write saves to its own
; savedMaps folder without admin rights. No UAC prompt.
PrivilegesRequired=lowest
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
SetupIconFile=..\resources\mario.ico
UninstallDisplayIcon={app}\{#AppExe}
OutputDir=Output
OutputBaseFilename=Mario-CS202-Setup-{#AppVersion}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#BuildDir}\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\*";     DestDir: "{app}\assets";     Excludes: "*.h"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\world-maps\*"; DestDir: "{app}\world-maps"; Flags: ignoreversion recursesubdirs createallsubdirs

[Dirs]
; The game lists saves from ./savedMaps and fails if the folder is missing
Name: "{app}\savedMaps"

[Icons]
; The game loads assets relative to its working directory, so shortcuts must start in {app}
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
