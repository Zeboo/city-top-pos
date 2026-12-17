@echo off
setlocal
cd /d "%~dp0"
if not exist .venv-legacy\Scripts\python.exe (
  echo Python 3.9 legacy environment is required.
  exit /b 1
)
echo Verifying the required Python 3.9 and PySide2 build environment...
.venv-legacy\Scripts\python.exe -c "import sys, PySide2; print(sys.version); print(PySide2.__file__)"
if errorlevel 1 exit /b 1
.venv-legacy\Scripts\python.exe -m PyInstaller --noconfirm --clean --distpath build-flavour-rush\pulao\dist --workpath build-flavour-rush\pulao\work top_city_flavour_rush_onefile.spec
if errorlevel 1 exit /b 1
.venv-legacy\Scripts\python.exe -m PyInstaller --noconfirm --clean --distpath build-flavour-rush\fastfood\dist --workpath build-flavour-rush\fastfood\work top_city_flavour_rush_fastfood_onefile.spec
if errorlevel 1 exit /b 1
if not exist build-flavour-rush\pulao\app mkdir build-flavour-rush\pulao\app
if not exist build-flavour-rush\fastfood\app mkdir build-flavour-rush\fastfood\app
copy /y build-flavour-rush\pulao\dist\FlavourRushPulaoPOSOffline.exe build-flavour-rush\pulao\app\FlavourRushPulaoPOSOffline.exe
if errorlevel 1 exit /b 1
copy /y build-flavour-rush\fastfood\dist\FlavourRushFastFoodPOSOffline.exe build-flavour-rush\fastfood\app\FlavourRushFastFoodPOSOffline.exe
if errorlevel 1 exit /b 1
echo Pulao counter: build-flavour-rush\pulao\app\FlavourRushPulaoPOSOffline.exe
echo Fast food counter: build-flavour-rush\fastfood\app\FlavourRushFastFoodPOSOffline.exe
echo Compile both installer scripts in installer with Inno Setup 6.
