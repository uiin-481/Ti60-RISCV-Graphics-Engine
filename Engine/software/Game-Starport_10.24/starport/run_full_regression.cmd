@echo off
setlocal
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0publish_starport.ps1" -RunTests %*
set "publish_exit=%ERRORLEVEL%"
echo.
if not "%publish_exit%"=="0" (
    echo Full regression publish failed. Please copy the error output for troubleshooting.
) else (
    echo Full regression publish completed. Check the dist folder for the ZIP.
)
pause
exit /b %publish_exit%
