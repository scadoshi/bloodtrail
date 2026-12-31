; Builds Altar-Setup.exe. Installs for the current user, so Windows doesn't ask for an admin.
[Setup]
AppId={{7B0C3C52-5E0B-4B53-9C0E-6E3B7A1D4F20}
AppName=Altar
AppVersion=0.1.0
AppPublisher=scadoshi
AppPublisherURL=https://github.com/scadoshi/altar
DefaultDirName={localappdata}\Programs\Altar
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\out
OutputBaseFilename=Altar-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\altar.exe
CloseApplications=yes

[Files]
Source: "..\out\Altar\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{userprograms}\Altar"; Filename: "{app}\altar.exe"

[Run]
Filename: "{app}\altar.exe"; Description: "Open Altar"; Flags: nowait postinstall skipifsilent
