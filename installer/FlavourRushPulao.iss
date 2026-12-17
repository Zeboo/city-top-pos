#define AppVersion "1.0.0"
#define BuildSource "..\build-flavour-rush\pulao\app"
#define OutputDirectory "..\build-flavour-rush\pulao\installer"
[Setup]
AppId={{5052D860-0924-4C60-A708-4EF48106C348}
AppName=Flavour Rush Pulao Counter
AppVersion={#AppVersion}
AppPublisher=Flavour Rush
DefaultDirName={localappdata}\Programs\FlavourRushPulaoPOS
DefaultGroupName=Flavour Rush Pulao
DisableProgramGroupPage=yes
OutputDir={#OutputDirectory}
OutputBaseFilename=FlavourRush-Pulao-Setup
SetupIconFile=..\app\resources\flavour_rush.ico
UninstallDisplayIcon={app}\FlavourRushPulaoPOSOffline.exe
Compression=lzma2/ultra64
SolidCompression=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
WizardStyle=modern
[Files]
Source: "{#BuildSource}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
[Icons]
Name: "{autodesktop}\Flavour Rush Pulao"; Filename: "{app}\FlavourRushPulaoPOSOffline.exe"; IconFilename: "{app}\FlavourRushPulaoPOSOffline.exe"
Name: "{autoprograms}\Flavour Rush Pulao"; Filename: "{app}\FlavourRushPulaoPOSOffline.exe"; IconFilename: "{app}\FlavourRushPulaoPOSOffline.exe"
[Run]
Filename: "{app}\FlavourRushPulaoPOSOffline.exe"; Description: "Launch Flavour Rush Pulao POS"; Flags: nowait postinstall skipifsilent
