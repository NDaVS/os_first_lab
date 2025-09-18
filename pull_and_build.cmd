@echo off
SETLOCAL ENABLEDELAYEDEXPANSION

SET RED=ERROR:
SET GREEN=INFO:
SET YELLOW=WARN:

SET "SCRIPTS_DIR=%~dp0"
SET "BUILD_DIR=%SCRIPTS_DIR%build"

cd /d "%SCRIPTS_DIR%"

echo %GREEN% ===     UPDATE REPOSITORY     ===
git fetch
git pull --squash || echo %RED% no repo or no set remote
echo %GREEN% ===     ALL UP TO DATE     ===

if not exist "%BUILD_DIR%" (
    mkdir "%BUILD_DIR%"
    echo %YELLOW% ===     MAKE BUILT DIR     ===
)

cd /d "%BUILD_DIR%"

color 0f
echo %GREEN% ===     CONFIGURE CMAKE     ===
echo Choose build type:
echo 1) Debug
echo 2) Release
set /p choice="Your choice (Default - Release): "

if "%choice%"=="" (
    set "build_type=Release"
) else if "%choice%"=="1" (
    set "build_type=Debug"
) else (
    set "build_type=Release"
)

echo Configure in %build_type% mode
cmake -S .. -DCMAKE_BUILD_TYPE=%build_type% -B Build -G "MinGW Makefiles"

echo %GREEN% +++     CMAKE IS COMPILED     +++

echo %GREEN% ===     BUILDING PROJECT     ===
cmake --build . --config %build_type%
echo %GREEN% +++     BUILDING COMPLETE     +++

echo %GREEN% ===     START UP PROJECT     ===
if exist "hello_world.exe" (
    hello_world.exe
) else (
    echo %RED% NO SUCH FILE: %BUILD_DIR%\hello_world.exe
)

ENDLOCAL
pause
