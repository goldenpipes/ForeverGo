@echo off
rem Saves ForeverGo's frame rate, temperature and DXVK messages to a log file while you play.
rem Put this file in the scrcpy folder (next to adb.exe) and double-click it BEFORE starting the game.
rem Press Ctrl+C when you are done, then send the log file.

cd /d "%~dp0"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss"') do set STAMP=%%i
set LOG=forevergo-log-%STAMP%.txt

adb logcat -c
echo Recording to %LOG%. Play now; press Ctrl+C here when you are done.
adb logcat -v time -s FGDEV-stats FGDEV-wine FGDEV-launch FGDEV-session > "%LOG%"
echo Saved %LOG%
pause
