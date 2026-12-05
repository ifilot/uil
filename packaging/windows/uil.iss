#define AppName GetEnv("UIL_APP_NAME")
#define AppDisplayName GetEnv("UIL_APP_DISPLAY_NAME")
#define AppPublisher GetEnv("UIL_APP_PUBLISHER")
#define AppUrl GetEnv("UIL_APP_URL")
#define AppVersion GetEnv("UIL_VERSION")
#define ExeName GetEnv("UIL_EXE_NAME")
#define LicenseFile GetEnv("UIL_LICENSE_FILE")
#define SourceDir GetEnv("UIL_STAGE_DIR")
#define OutputDir GetEnv("UIL_OUTPUT_DIR")
#define OutputBaseFilename GetEnv("UIL_OUTPUT_BASE")
#define PresentationProgId "IvoFilot.UilPresentation"

[Setup]
AppId={{6D59B16D-C1B8-482E-B190-7022D4A414B1}
AppName={#AppDisplayName}
AppVersion={#AppVersion}
AppVerName={#AppDisplayName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppUrl}
AppSupportURL={#AppUrl}
AppUpdatesURL={#AppUrl}
DefaultDirName={localappdata}\Programs\{#AppName}
DefaultGroupName={#AppDisplayName}
DisableProgramGroupPage=yes
LicenseFile={#LicenseFile}
OutputDir={#OutputDir}
OutputBaseFilename={#OutputBaseFilename}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
SetupIconFile=..\..\resources\icons\uil.ico
UninstallDisplayIcon={app}\{#ExeName}
SetupLogging=yes
CloseApplications=yes
RestartApplications=no
ChangesAssociations=yes
MinVersion=10.0
VersionInfoDescription={#AppDisplayName} Windows Installer
VersionInfoCompany={#AppPublisher}
VersionInfoCopyright=Copyright (C) 2026 Ivo Filot
VersionInfoProductName={#AppDisplayName}
VersionInfoProductVersion={#AppVersion}
VersionInfoVersion={#AppVersion}

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Registry]
Root: HKA; Subkey: "Software\Classes\{#PresentationProgId}"; ValueType: string; ValueData: "UIL Presentation"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\{#PresentationProgId}\DefaultIcon"; ValueType: string; ValueData: """{app}\{#ExeName}"",0"
Root: HKA; Subkey: "Software\Classes\{#PresentationProgId}\shell\open\command"; ValueType: string; ValueData: """{app}\{#ExeName}"" ""%1"""
; Windows ignores this fallback after uninstall removes the ProgID.
Root: HKA; Subkey: "Software\Classes\.uil"; ValueType: string; ValueData: "{#PresentationProgId}"; Check: ShouldRegisterPresentationDefault
Root: HKA; Subkey: "Software\Classes\.uil\OpenWithProgids"; ValueType: string; ValueName: "{#PresentationProgId}"; ValueData: ""; Flags: uninsdeletevalue uninsdeletekeyifempty
Root: HKA; Subkey: "Software\Classes\Applications\{#ExeName}\SupportedTypes"; ValueType: string; ValueName: ".uil"; ValueData: ""; Flags: uninsdeletevalue uninsdeletekeyifempty

[Icons]
Name: "{autoprograms}\{#AppDisplayName}"; Filename: "{app}\{#ExeName}"; WorkingDir: "{app}"
Name: "{autodesktop}\{#AppDisplayName}"; Filename: "{app}\{#ExeName}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#ExeName}"; Description: "{cm:LaunchProgram,{#AppDisplayName}}"; Flags: nowait postinstall skipifsilent

[Code]
function ShouldRegisterPresentationDefault: Boolean;
var
  ExistingProgId: String;
begin
  Result := not RegQueryStringValue(HKCR, '.uil', '', ExistingProgId) or
    (ExistingProgId = '');
end;
