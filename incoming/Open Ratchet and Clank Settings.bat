@echo off
setlocal DisableDelayedExpansion
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\portable-launcher.ps1" -Settings %*
set "launchResult=%errorlevel%"
if "%launchResult%"=="0" exit /b 0
echo.
echo Startup failed. Read the message above.
pause
exit /b %launchResult%
