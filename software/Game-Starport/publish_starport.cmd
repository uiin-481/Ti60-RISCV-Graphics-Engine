@echo off
setlocal
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0publish_starport.ps1" %*
set "publish_exit=%ERRORLEVEL%"
echo.
if not "%publish_exit%"=="0" (
    echo Packaging failed. Please copy the error output for troubleshooting.
) else (
    echo Packaging completed. Check the dist folder for the ZIP.
)
pause
exit /b %publish_exit%
