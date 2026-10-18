@echo off
title SunOS 1.1 on a Sun-2/120 (tme) - DO NOT CLOSE THIS WINDOW
cd /d "%~dp0machine"
echo SunOS 1.1 on an emulated Sun-2/120. The Sun's screen opens in another window.
echo To stop: in the Sun type sync and /etc/halt, then menu Screen - Quit.
echo Do not close this window while the Sun is running.
echo.
"%~dp0tme\bin\tmesh.exe" -c SUN2-SUNOS11
set RC=%errorlevel%
echo.
if not "%RC%"=="0" (
  echo The emulator stopped with error %RC%. See the messages above.
  pause
  exit /b %RC%
)
echo The emulator has stopped. You can close this window.
pause
