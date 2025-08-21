@echo off

REM Update Windows
echo Updating Windows...
powershell -Command "Start-Process 'ms-settings:windowsupdate-action'"

REM Install Chocolatey (Windows package manager) if not installed
where choco >nul 2>&1
if errorlevel 1 (
    echo Installing Chocolatey...
    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
     "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"
) else (
    echo Chocolatey already installed.
)

REM Wait for Chocolatey installation
timeout /t 10

REM Install software using Chocolatey
echo Installing required software...
choco install -y  opera vscode 7zip.install git python openjdk cmder vlc
choco upgrade -y all

echo Required software installed.
pause
``````
