@echo off
setlocal
cd /d "%~dp0"
if not exist .venv-legacy\Scripts\python.exe (
  echo Python 3.9 legacy environment is required.
  exit /b 1
)
.venv-legacy\Scripts\python.exe -m PyInstaller --noconfirm --clean --distpath build-flavour-rush\dist --workpath build-flavour-rush\work top_city_flavour_rush_onefile.spec
if errorlevel 1 exit /b 1
if not exist build-flavour-rush\FlavourRushPOS mkdir build-flavour-rush\FlavourRushPOS
copy /y build-flavour-rush\dist\FlavourRushPOSOffline.exe build-flavour-rush\FlavourRushPOS\FlavourRushPOSOffline.exe
if errorlevel 1 exit /b 1
echo Branch application: build-flavour-rush\FlavourRushPOS\FlavourRushPOSOffline.exe
echo Compile installer with installer\FlavourRushPOS.iss
