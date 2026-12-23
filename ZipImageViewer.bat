@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "PATH=%~dp0w64devkit\bin;%PATH%"
set "NAME=%~n0"

if exist "headers\viewer plugins.h" goto build
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest 'https://gpsoft.com.au' -OutFile 'opus_sdk.zip'; Expand-Archive -Force 'opus_sdk.zip' '.'"
if exist "opus_sdk.zip" del "opus_sdk.zip"
if not exist "headers\viewer plugins.h" exit /b 1

:build
g++ -shared -O2 -s -static -DUNICODE -D_UNICODE -Iheaders -o "%NAME%.dll" "%NAME%.cpp" -lwindowscodecs -lshlwapi -lole32 -loleaut32 -luuid -lgdi32 -Wl,--kill-at
if errorlevel 1 exit /b 1
echo Built %~dp0%NAME%.dll