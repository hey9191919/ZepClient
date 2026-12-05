@echo off
title ZepClient Launcher
echo Installing ZepClient dependencies...
npm install
if errorlevel 1 (
  echo.
  echo npm install failed. Make sure Node.js LTS is installed and internet access is available.
  pause
  exit /b 1
)
echo.
echo Starting ZepClient...
npm start
