@echo off
:: Check for administrative privileges
net session >nul 2>&1
if %errorLevel% == 0 (
    echo [OK] Running as Administrator.
) else (
    echo [ERROR] Please run this script as Administrator!
    echo Right-click this file and select "Run as administrator".
    pause
    exit /b 1
)

set "SOURCE_DIR=%~dp0"
set "TARGET_DIR=C:\Program Files (x86)\MyPublicWiFi\Web"

echo Copying fixed HTML files to %TARGET_DIR%...

if not exist "%TARGET_DIR%" (
    echo [ERROR] MyPublicWiFi Web directory not found at %TARGET_DIR%
    pause
    exit /b 1
)

:: Backup original files if they haven't been backed up yet
if not exist "%TARGET_DIR%\login.html.bak" (
    echo Creating backups...
    copy "%TARGET_DIR%\login.html" "%TARGET_DIR%\login.html.bak"
    copy "%TARGET_DIR%\success.html" "%TARGET_DIR%\success.html.bak"
)

copy /y "%SOURCE_DIR%login.html" "%TARGET_DIR%\login.html"
copy /y "%SOURCE_DIR%success.html" "%TARGET_DIR%\success.html"

echo.
echo [SUCCESS] Files have been updated successfully!
echo You can now restart MyPublicWiFi to see the changes.
echo.
pause
