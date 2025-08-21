# README.md

## Post-Build Setup for Ryzen 7 5800X Gaming PC with Windows 11

---

### 1. BIOS Setup (Asus ROG Strix B550-A Gaming)

1. Power on PC and press `DEL` or `F2` to enter BIOS.
2. **Update BIOS:**  
   - Download latest BIOS from [Asus Support site](https://www.asus.com/motherboards-components/motherboards/rog-strix/rog-strix-b550-a-gaming/helpdesk_bios/) using another machine.  
   - Copy to USB drive.  
   - Use “EZ Flash” utility in BIOS to update.
3. **Enable XMP/DOCP for RAM:**  
   - Navigate to `Ai Tweaker` > `DOCP` Profile > Enable profile for DDR4-3600 (your RAM’s rated speed).  
   - Save and exit.
4. **Check CPU and system temperatures:**  
   - Go to `Monitor` tab.  
   - Optional: Set custom fan curves in `Q-Fan Configuration` for cooling and noise balance.
5. **Set Boot Priority:**  
   - Under `Boot` tab, set your OS installation media (USB/DVD) as primary boot device.
6. Save changes and restart.

---

### 2. Windows 11 Installation

1. Create a bootable USB with Windows 11 using the [Microsoft Media Creation Tool](https://www.microsoft.com/software-download/windows11).
2. Boot PC from USB (ensure BIOS boot order is correct).
3. Follow on-screen installation process.
4. When prompted, connect to the internet and sign in with a Microsoft account.
5. Complete installation and install Windows updates.

---

### 3. Post-Installation Windows 11 Setup

1. **Windows Update:**  
   - Go to `Settings` > `Update & Security` > `Windows Update` > `Check for updates` and install all updates.
2. **Install AMD Chipset Drivers:**  
   - Download from [AMD Support](https://www.amd.com/en/support) > Chipsets > Ryzen 5000 Series / B550  
   - Install and reboot.
3. **Install AMD Radeon GPU Drivers:**  
   - Download latest Radeon Software from AMD official website (select RX 6700 series).  
   - Install and reboot.
4. **Power Plan Setup:**  
   - Go to `Control Panel` > `Power Options` > Select `High Performance` or configure custom plan.
5. **Enable Game Mode:**  
   - `Settings` > `Gaming` > Game Mode > `On`
6. **Optional Windows Features:**  
   - Enable Virtualization if using VMs via BIOS and Windows Features > Hyper-V.
7. **Install Monitoring Utilities:**  
   - CPU: Ryzen Master (optional)  
   - GPU: Radeon Software  
   - System: HWInfo, MSI Afterburner (optional)
8. **Set Startup Programs:**  
   - Use Task Manager > Startup tab to disable unnecessary startup apps.

---

### 4. Batch Script to Install Required Software

Rename this file as `install_required.bat`.

```batch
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
choco install -y googlechrome firefox vscode 7zip git python nodejs openjdk cmder
choco upgrade -y all

echo Required software installed.
pause
```

---

### 5. Batch Script for User-Selectable Software Installation

Save this file as `install_choice.bat`.

```batch
@echo off
setlocal enabledelayedexpansion

REM Define software list with IDs
set "softwares[1]=Spotify"
set "softwares[2]=Discord"
set "softwares[3]=Slack"
set "softwares[4]=Steam"
set "softwares[5]=OBS-Studio"

echo Select software to install by typing its number(s) separated by space.
echo Available options:
echo 1) Spotify
echo 2) Discord
echo 3) Slack
echo 4) Steam
echo 5) OBS-Studio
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
```
