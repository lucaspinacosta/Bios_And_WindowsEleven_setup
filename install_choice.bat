@echo off
setlocal enabledelayedexpansion

REM Define software list with IDs
set "softwares[1]=spotify"
set "softwares[2]=discord"
set "softwares[3]=slack"
set "softwares[4]=obs-studio"
set "softwares[5]=steam"
set "softwares[6]=epicgameslauncher"
set "softwares[7]=goggalaxy"
set "softwares[8]=nordvpn"
set "softwares[9]=warp-terminal"


echo Select software to install by typing its number(s) separated by space.
echo Available options:
echo 1) Spotify
echo 2) Discord
echo 3) Slack
echo 4) OBS-Studio
echo 5) Steam
echo 6) Epic Games Launcher
echo 7) GOG Galaxy
echo 8) NordVPN
echo 9) Warp Terminal
echo.

set /p choice=Enter number(s) to install (e.g. 1 4 5):

REM Install Chocolatey if not installed
where choco >nul 2>&1
if errorlevel 1 (
    echo Installing Chocolatey...
    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
     "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"
)

for %%a in (%choice%) do (
    set sw=!softwares[%%a]!
    if defined sw (
        echo Installing !sw!...
        choco install -y !sw!
    ) else (
        echo Invalid choice: %%a
    )
)

echo Installation complete.
pause
``````
