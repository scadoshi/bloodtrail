; Builds Waystone-Setup.exe. Installs for the current user, so Windows doesn't ask for an admin.
[Setup]
AppId={{7B0C3C52-5E0B-4B53-9C0E-6E3B7A1D4F20}
AppName=Waystone
AppVersion=0.1.0
AppPublisher=scadoshi
AppPublisherURL=https://github.com/scadoshi/waystone
DefaultDirName={localappdata}\Programs\Waystone
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\out
OutputBaseFilename=Waystone-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\waystone.exe
CloseApplications=yes

[Files]
Source: "..\out\Waystone\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{userprograms}\Waystone"; Filename: "{app}\waystone.exe"

[Run]
Filename: "{app}\waystone.exe"; Description: "Open Waystone"; Flags: nowait postinstall skipifsilent
