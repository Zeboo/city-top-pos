#define AppVersion "1.0.0"
#define BuildSource "..\build-flavour-rush\FlavourRushPOS"
#define OutputDirectory "..\build-flavour-rush\installer"

[Setup]
AppId={{AC98108C-AB49-4AA8-A32F-2396685F3B82}
AppName=Flavour Rush POS
AppVersion={#AppVersion}
AppPublisher=Flavour Rush
DefaultDirName={localappdata}\Programs\FlavourRushPOS
DefaultGroupName=Flavour Rush POS
DisableProgramGroupPage=yes
OutputDir={#OutputDirectory}
OutputBaseFilename=FlavourRushPOS-Setup
SetupIconFile=..\app\resources\top_city_pos.ico
UninstallDisplayIcon={app}\FlavourRushPOSOffline.exe
Compression=lzma2/ultra64
SolidCompression=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
DirExistsWarning=no

[Files]
Source: "{#BuildSource}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autodesktop}\Flavour Rush POS"; Filename: "{app}\FlavourRushPOSOffline.exe"; WorkingDir: "{app}"
Name: "{autoprograms}\Flavour Rush POS"; Filename: "{app}\FlavourRushPOSOffline.exe"; WorkingDir: "{app}"

[Run]
Filename: "{app}\FlavourRushPOSOffline.exe"; Description: "Launch Flavour Rush POS"; Flags: nowait postinstall skipifsilent
