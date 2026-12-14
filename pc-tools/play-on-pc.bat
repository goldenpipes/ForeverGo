@echo off
rem Mirror the phone on this PC with scrcpy, using the PC's keyboard and mouse as real USB devices.
rem Put this file in the scrcpy folder (next to scrcpy.exe) and double-click it.
rem Left Alt releases the mouse back to the PC. Close the scrcpy window to stop.

cd /d "%~dp0"
if not exist scrcpy.exe (
    echo scrcpy.exe was not found. Put this file in the scrcpy folder, next to scrcpy.exe.
    pause
    exit /b 1
)

echo Checking the phone is connected...
adb devices | findstr /r /c:"device$" >nul
if errorlevel 1 (
    echo No phone found. Plug it in with USB, unlock it, and tap Allow on the USB debugging prompt.
    adb devices
    pause
    exit /b 1
)

set OPTS=--max-fps=60 --video-bit-rate=8M --stay-awake --window-title="Pixel"

echo Starting scrcpy with a USB keyboard and mouse (AOA)...
scrcpy --keyboard=aoa --mouse=aoa %OPTS%
if not errorlevel 1 goto :eof

echo.
echo AOA mode did not start. Trying UHID mode...
scrcpy --keyboard=uhid --mouse=uhid %OPTS%
if not errorlevel 1 goto :eof

echo.
echo scrcpy could not start. The messages above say why.
pause
