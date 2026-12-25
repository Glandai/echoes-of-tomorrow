; L'installeur Windows du jeu, fabriqué par Inno Setup (https://jrsoftware.org) dans .github/workflows/installeur.yml.
; Il attend le jeu dans le dossier "jeu", à la racine.
#define Version "0.1.1"

[Setup]
AppId={{34DFB757-728F-4C7C-A87D-1B4E00427C75}
AppName=Echoes of Tomorrow
AppVersion={#Version}
AppPublisher=Glandai
AppPublisherURL=https://github.com/Glandai/echoes-of-tomorrow
DefaultDirName={autopf}\Echoes of Tomorrow
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
UninstallDisplayIcon={app}\EchoesOfTomorrow.exe
UninstallDisplayName=Echoes of Tomorrow
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SourceDir=..
OutputDir=sortie
OutputBaseFilename=EchoesOfTomorrow-{#Version}-windows

[Languages]
Name: "fr"; MessagesFile: "compiler:Languages\French.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "jeu\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{autoprograms}\Echoes of Tomorrow"; Filename: "{app}\EchoesOfTomorrow.exe"
Name: "{autodesktop}\Echoes of Tomorrow"; Filename: "{app}\EchoesOfTomorrow.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\EchoesOfTomorrow.exe"; Description: "{cm:LaunchProgram,Echoes of Tomorrow}"; Flags: nowait postinstall skipifsilent
