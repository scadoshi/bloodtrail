; Builds Bloodtrail-Setup.exe. Installs for the current user, so Windows doesn't ask for an admin.
[Setup]
AppId={{7B0C3C52-5E0B-4B53-9C0E-6E3B7A1D4F20}
AppName=Bloodtrail
AppVersion=0.2.2
AppPublisher=scadoshi
AppPublisherURL=https://github.com/scadoshi/bloodtrail
DefaultDirName={localappdata}\Programs\Bloodtrail
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\out
OutputBaseFilename=Bloodtrail-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SetupIconFile=icon\bloodtrail.ico
UninstallDisplayIcon={app}\bloodtrail.exe
CloseApplications=yes

[Files]
Source: "..\out\Bloodtrail\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{userprograms}\Bloodtrail"; Filename: "{app}\bloodtrail.exe"

[Run]
Filename: "{app}\bloodtrail.exe"; Description: "Open Bloodtrail"; Flags: nowait postinstall skipifsilent
; Bloodtrail updating itself: open the new one.
Filename: "{app}\bloodtrail.exe"; Flags: nowait; Check: Reopen

[Code]
function Reopen: Boolean;
begin
  Result := ExpandConstant('{param:REOPEN|0}') = '1';
end;
