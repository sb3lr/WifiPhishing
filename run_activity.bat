@echo off
setlocal enabledelayedexpansion

:: Get the directory where the batch file is located
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

echo ===================================================
echo [!] Cybersecurity Activity - Activity Manager
echo ===================================================
echo.

:: 1. Pre-start cleanup (Ensure Port 8001 is free)
echo [+] Cleaning up Port 8001...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8001 ^| findstr LISTENING') do (
    echo [!] Found existing process %%a on Port 8001. Killing it...
    taskkill /F /PID %%a >nul 2>&1
)

:: 2. Launching Phishing Server
echo [+] Launching Python Backend...
echo.

cd /d "%SCRIPT_DIR%backend"
python main.py

:: 3. Post-stop cleanup (In case of crash)
echo.
echo [+] Cleaning up processes...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8001 ^| findstr LISTENING') do (
    taskkill /F /PID %%a >nul 2>&1
)

echo.
echo [!] Activity has stopped.
echo.
pause
