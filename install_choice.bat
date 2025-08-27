@echo off
setlocal EnableExtensions EnableDelayedExpansion
title App Installer

REM -------------------- Self-elevate to Administrator --------------------
net session >nul 2>&1
if errorlevel 1 (
  echo [i] Requesting administrator privileges...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

REM -------------------- Define package maps --------------------
REM Chocolatey IDs
set "softwares[1]=spotify"
set "softwares[2]=discord"
set "softwares[3]=slack"
set "softwares[4]=obs-studio"
set "softwares[5]=steam"
set "softwares[6]=epicgameslauncher"
set "softwares[7]=goggalaxy"
set "softwares[8]=nordvpn"
set "softwares[9]=warp-terminal"

REM Winget IDs (exact match with -e)
set "winget[1]=SpotifyAB.Spotify"
set "winget[2]=Discord.Discord"
set "winget[3]=SlackTechnologies.Slack"
set "winget[4]=OBSProject.OBSStudio"
set "winget[5]=Valve.Steam"
set "winget[6]=EpicGames.EpicGamesLauncher"
set "winget[7]=GOG.Galaxy"
set "winget[8]=NordVPN.NordVPN"
set "winget[9]=Warp.Warp"

REM -------------------- Menu --------------------
echo Select software to install by typing its number(s) separated by spaces, or type ALL.
echo.
echo  1) Spotify
echo  2) Discord
echo  3) Slack
echo  4) OBS Studio
echo  5) Steam
echo  6) Epic Games Launcher
echo  7) GOG Galaxy
echo  8) NordVPN
echo  9) Warp Terminal
echo.
set "choice="
set /p choice=Enter number(s) (e.g. 1 4 5) or ALL: 

if /I "%choice%"=="ALL" set "choice=1 2 3 4 5 6 7 8 9"
if "%choice%"=="" (
  echo [!] No selection provided. Exiting.
  pause
  exit /b 1
)

REM -------------------- Ensure Chocolatey (skip if present) --------------
set "CHOCO_BIN=%ProgramData%\chocolatey\bin"
if exist "%CHOCO_BIN%\choco.exe" (
  echo [i] Chocolatey already present.
) else (
  if exist "%ProgramData%\chocolatey" (
    echo [i] Chocolatey folder exists, attempting to use it...
  ) else (
    echo [i] Installing Chocolatey...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; iwr https://community.chocolatey.org/install.ps1 -UseBasicParsing | iex"
  )
)

if exist "%CHOCO_BIN%\choco.exe" set "PATH=%CHOCO_BIN%;%PATH%"
if exist "%CHOCO_BIN%\refreshenv.cmd" call "%CHOCO_BIN%\refreshenv.cmd" >nul 2>nul
where choco >nul 2>&1
if not errorlevel 1 choco feature enable -n=allowGlobalConfirmation >nul 2>nul

REM -------------------- Winget availability --------------------
where winget >nul 2>&1
set "HAVE_WINGET=0"
if not errorlevel 1 set "HAVE_WINGET=1"

echo.
echo [i] Starting installations...
echo.

for %%a in (%choice%) do (
  call :install_one %%a
)

echo [i] Done. Some apps may need sign-out/in or a reboot.
echo.
pause
exit /b 0

REM ==================== Subroutines ====================

:install_one
set "idx=%~1"
set "sw="
set "wg="
set "sw=!softwares[%idx%]!"
set "wg=!winget[%idx%]!"

if not defined sw (
  echo [x] Invalid selection: %idx%
  echo.
  goto :eof
)

echo [>] Installing %idx%: !sw!

REM ---- Try Chocolatey first ----
where choco >nul 2>&1
if not errorlevel 1 (
  choco install -y --no-progress "!sw!"
  if not errorlevel 1 (
    echo [✓] Installed via Chocolatey: !sw!
    echo.
    goto :eof
  ) else (
    echo [!] Chocolatey failed or package not found: !sw!
  )
) else (
  echo [i] Chocolatey not available.
)

REM ---- Fallback to winget ----
if "!HAVE_WINGET!"=="1" (
  if defined wg (
    echo [>] Trying winget: !wg!
    winget install -e --id "!wg!" --silent --accept-source-agreements --accept-package-agreements
    if not errorlevel 1 (
      echo [✓] Installed via winget: !wg!
      echo.
      goto :eof
    ) else (
      echo [x] winget install failed for: !wg!
    )
  ) else (
    echo [i] No winget mapping for selection %idx%.
  )
) else (
  echo [i] winget not available on this system.
)

echo [x] Could not install selection %idx% (!sw!). Skipping.
echo.
goto :eof
