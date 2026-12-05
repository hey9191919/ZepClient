@echo off
title Build ZepClient Launcher
echo Installing dependencies...
npm install
if errorlevel 1 goto :fail
echo Building Windows installer...
npm run dist
if errorlevel 1 goto :fail
echo.
echo Done. Check the release folder for the installer.
pause
exit /b 0
:fail
echo.
echo Build failed.
pause
exit /b 1
