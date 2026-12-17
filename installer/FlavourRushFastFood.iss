#define AppVersion "1.0.0"
#define BuildSource "..\build-flavour-rush\fastfood\app"
#define OutputDirectory "..\build-flavour-rush\fastfood\installer"
[Setup]
AppId={{BF526D76-40B3-4596-9866-E56071DC6B10}
AppName=Flavour Rush Fast Food Counter
AppVersion={#AppVersion}
AppPublisher=Flavour Rush
DefaultDirName={localappdata}\Programs\FlavourRushFastFoodPOS
DefaultGroupName=Flavour Rush Fast Food
DisableProgramGroupPage=yes
OutputDir={#OutputDirectory}
OutputBaseFilename=FlavourRush-FastFood-Setup
SetupIconFile=..\app\resources\flavour_rush.ico
UninstallDisplayIcon={app}\FlavourRushFastFoodPOSOffline.exe
Compression=lzma2/ultra64
SolidCompression=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
WizardStyle=modern
[Files]
Source: "{#BuildSource}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
[Icons]
Name: "{autodesktop}\Flavour Rush Fast Food"; Filename: "{app}\FlavourRushFastFoodPOSOffline.exe"; IconFilename: "{app}\FlavourRushFastFoodPOSOffline.exe"
Name: "{autoprograms}\Flavour Rush Fast Food"; Filename: "{app}\FlavourRushFastFoodPOSOffline.exe"; IconFilename: "{app}\FlavourRushFastFoodPOSOffline.exe"
[Run]
Filename: "{app}\FlavourRushFastFoodPOSOffline.exe"; Description: "Launch Flavour Rush Fast Food POS"; Flags: nowait postinstall skipifsilent
