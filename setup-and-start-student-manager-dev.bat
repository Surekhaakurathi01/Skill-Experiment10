@echo off
setlocal

set "APP_DIR=%~dp0skill-10\student-manager"

if not exist "%APP_DIR%\package.json" (
  echo Could not find project folder:
  echo %APP_DIR%
  exit /b 1
)

cd /d "%APP_DIR%"

if /I "%~1"=="--check" (
  echo Project path is valid:
  echo %CD%
  exit /b 0
)

npm install
if errorlevel 1 exit /b 1

npm run dev