@echo off
setlocal

set "RESTART_SCRIPT=%~dp0restart-student-manager-dev.bat"

if not exist "%RESTART_SCRIPT%" (
  echo Could not find restart launcher:
  echo %RESTART_SCRIPT%
  exit /b 1
)

call "%RESTART_SCRIPT%" %*