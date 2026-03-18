@echo off
setlocal

set "SETUP_SCRIPT=%~dp0setup-and-start-student-manager-dev.bat"

if not exist "%SETUP_SCRIPT%" (
  echo Could not find launcher script:
  echo %SETUP_SCRIPT%
  exit /b 1
)

echo Checking port 5173...
for /f "tokens=5" %%P in ('netstat -aon ^| findstr /R /C:":5173 .*LISTENING"') do (
  echo Stopping process %%P using port 5173...
  taskkill /PID %%P /F >nul 2>&1
)

if /I "%~1"=="--check" (
  echo Restart script is ready.
  exit /b 0
)

call "%SETUP_SCRIPT%"