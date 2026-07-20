#define MyAppName "Video Frame Annotator"
#define MyAppVersion "1.0"
#define MyAppPublisher "Phil"
#define MyAppExeName "video-frame-annotator.exe"

[Setup]
AppId={{A8F68DCB-B89D-4C89-A426-E2A9F9B65E76}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={pf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputBaseFilename=VideoFrameAnnotatorSetup
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin
SetupIconFile=icon.ico

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "icon.ico"; DestDir: "{app}"; Flags: ignoreversion

[Registry]
; Add context menu for MP4 files
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\AddFrameNumbers"; ValueType: string; ValueName: ""; ValueData: "Add Frame Numbers"; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\AddFrameNumbers\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" -i ""%1"""; Flags: uninsdeletekey
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\AddFrameNumbers"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icon.ico"

; Optional: Add an icon and position in the context menu
Root: HKCR; Subkey: "SystemFileAssociations\.mp4\shell\AddFrameNumbers"; ValueType: string; ValueName: "Position"; ValueData: "Top"

[Code]
const 
  SHCNE_ASSOCCHANGED = $08000000;
  SHCNF_IDLIST = 0;

procedure SHChangeNotify(wEventId: Integer; uFlags: Integer; dwItem1: Integer; dwItem2: Integer); 
external 'SHChangeNotify@shell32.dll stdcall';

procedure CurStepChanged(CurStep: TSetupStep);
begin
    if CurStep = ssPostInstall then 
    begin
        // Refresh shell icons
        SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_IDLIST, 0, 0);
    end;
end; 