; L'installeur Windows du jeu, fabriqué par Inno Setup (https://jrsoftware.org) dans .github/workflows/installeur.yml.
; Il attend le jeu dans le dossier "jeu", à la racine.
#ifndef Version
  #define Version "0.3.0"
#endif

[Setup]
AppId={{34DFB757-728F-4C7C-A87D-1B4E00427C75}
AppName=ZarbZorb
AppVersion={#Version}
AppPublisher=Glandai
AppPublisherURL=https://github.com/Glandai/zarbzorb
DefaultDirName={autopf}\ZarbZorb
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
UninstallDisplayIcon={app}\ZarbZorb.exe
UninstallDisplayName=ZarbZorb
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SourceDir=..
OutputDir=sortie
OutputBaseFilename=ZarbZorb-{#Version}-windows

[Languages]
Name: "fr"; MessagesFile: "compiler:Languages\French.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "jeu\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

; Ce que laissait la version d'avant, quand le jeu s'appelait Echoes of Tomorrow.
[InstallDelete]
Type: files; Name: "{app}\EchoesOfTomorrow.*"
Type: files; Name: "{autoprograms}\Echoes of Tomorrow.lnk"
Type: files; Name: "{autodesktop}\Echoes of Tomorrow.lnk"

[Icons]
Name: "{autoprograms}\ZarbZorb"; Filename: "{app}\ZarbZorb.exe"
Name: "{autodesktop}\ZarbZorb"; Filename: "{app}\ZarbZorb.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\ZarbZorb.exe"; Description: "{cm:LaunchProgram,ZarbZorb}"; Flags: nowait postinstall skipifsilent
; Lancé par le jeu lui-même pour se mettre à jour : il le rouvre à la fin.
Filename: "{app}\ZarbZorb.exe"; Flags: nowait; Check: Relance

[Code]
function Relance: Boolean;
begin
  Result := ExpandConstant('{param:relance|0}') = '1';
end;
