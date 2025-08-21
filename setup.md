# setup.md

## Instructions for Setup Scripts

---

### Running the Required Software Installation Script (`install_required.bat`)

1. **Open Command Prompt as Administrator:**
   - Press `Win` key.
   - Type `cmd`.
   - Right-click on **Command Prompt** and select **Run as administrator**.
2. **Navigate to the folder** where `install_required.bat` is saved using the `cd` command. For example:  
   ```
   cd C:\Path\To\Scripts
   ```
3. **Run the script** by typing:
   ```
   install_required.bat
   ```
4. The script will:
   - Check and install Chocolatey if it’s missing (Windows package manager).
   - Run Windows Update settings.
   - Install a list of essential software (Google Chrome, Firefox, VSCode, 7-Zip, Git, Python, Node.js, OpenJDK, Cmder).
   - Upgrade any existing packages.
5. **Wait for the process to complete**, and press any key when prompted.

---

### Running the User-Selectable Software Installation Script (`install_choice.bat`)

1. **Open Command Prompt as Administrator:**
   - Same method as above.
2. **Navigate to the script folder:**
   ```
   cd C:\Path\To\Scripts
   ```
3. **Run the script** by typing:
   ```
   install_choice.bat
   ```
4. You will see a numbered list of software options.
5. **Type the number(s) corresponding to the software you want to install**, separated by spaces.  
   Example:  
   ```
   1 4 5
   ```
   This will install Spotify, Steam, and OBS-Studio.
6. The script will check if Chocolatey is installed and install it if necessary.
7. It will then install the selected software packages.
8. **Press any key when complete.**

---

### How to Add New Software to `install_choice.bat`

1. Open the `install_choice.bat` file in a text editor (e.g., Notepad or VSCode).
2. Find the section near the top that defines the software list, which looks like this:

   ```batch
   set "softwares[1]=Spotify"
   set "softwares[2]=Discord"
   set "softwares[3]=Slack"
   set "softwares[4]=Steam"
   set "softwares[5]=OBS-Studio"
   ```

3. Add a new line for each new software entry following the same format, incrementing the ID number, for example:

   ```batch
   set "softwares[6]=VLC"
   set "softwares[7]=Notepadplusplus"
   ```

4. Scroll down to where the software menu is displayed, and **add corresponding entries** for the new software so users know the IDs, for example:

   ```batch
   echo 6) VLC
   echo 7) Notepad++
   ```

5. Save the file.
6. To see the new options, run the script again; you can now choose the new software by entering its number.

**Note:** The software names must match the package names recognized by Chocolatey. You can search for package names on [Chocolatey.org](https://community.chocolatey.org/packages).

---

 
