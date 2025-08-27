@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Dev machine setup

REM --- Self-elevate to Administrator ---
net session >nul 2>&1
if errorlevel 1 (
  echo [i] Requesting administrator privileges...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

REM --- Windows Update (best-effort) ---
echo [i] Triggering Windows Update scan/install (best-effort)...
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { UsoClient StartScan; UsoClient StartDownload; UsoClient StartInstall } catch { Start-Process 'ms-settings:windowsupdate-action' }" 1>nul 2>nul

REM --- Install Chocolatey if missing ---
where choco >nul 2>&1
if errorlevel 1 (
  echo [i] Installing Chocolatey...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; iwr https://community.chocolatey.org/install.ps1 -UseBasicParsing | iex"
  if errorlevel 1 (
    echo [!] Chocolatey installation failed. Aborting.
    pause
    exit /b 1
  )
) else (
  echo [i] Chocolatey already installed.
)

REM Ensure choco is on PATH in this session
set "CHOCO_BIN=%ProgramData%\chocolatey\bin"
if exist "%CHOCO_BIN%\choco.exe" set "PATH=%CHOCO_BIN%;%PATH%"

REM Refresh env if available
if exist "%CHOCO_BIN%\refreshenv.cmd" call "%CHOCO_BIN%\refreshenv.cmd"

REM Optional: suppress prompts globally
choco feature enable -n=allowGlobalConfirmation >nul

REM --- Upgrade Chocolatey itself ---
echo [i] Upgrading Chocolatey core...
choco upgrade chocolatey -y --no-progress

REM --- Install/Upgrade packages ---
echo [i] Installing required software...
choco install -y --no-progress opera vscode 7zip.install git python openjdk cmder vlc

echo [i] Upgrading all packages to latest...
choco upgrade -y --no-progress all

echo.
echo [✓] Required software installed/updated.
echo     You may need to sign out/in (or reboot) for PATH changes to fully apply.
echo.
pause
endlocal
