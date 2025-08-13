Windows Defender Bypass

Overview
This project demonstrates an obfuscated PowerShell reverse shell (backdoor) with a staged delivery, evading Windows Defender and gaining persistent remote access on a test Windows 11 system. This was executed in a controlled, educational environment to highlight real-world offensive security tactics and raise awareness of endpoint protection loopholes.


Components
backdoor.ps1
Obfuscated PowerShell script that, when executed, opens a reverse shell back to the attacker's machine. This file is hosted on the attacker's local server

Windows Defender scans the PowerShell script for known malicious patterns and suspicious commands. Obfuscating our script disguises command strings and function names, making it much harder for signature-based antivirus tools and endpoint security solutions to detect and block your payload

![Alt-Text](assets/normal.png)
![Alt-Text](assets/obfuscated.png)

wallpaper.jpg
The malicious image file delivered to the target

wallpaper.ps1
PowerShell script that:
Downloads backdoor.ps1 from the attacker's server
Executes it
Sets up persistence for ongoing access

wallpaper.exe
wallpaper.ps1 converted to an executable using the ps2exe tool for stealthy distribution

Attack Workflow

1. Prepare Server
    Attacks hosts the backdoor.ps1 and setups a netcat listener to listen for incoming connections

2. Pakcage the payload
    using ps2exe convert the wallpaper.ps1 to wallpaper.exe
    Hide both wallpaper.exe and wallpaper.jpg inside a self-extracting RAR archive (using WinRAR), set to auto-open wallpaper.jpg upon extraction

3. Delivery

4. Execution
    When the victim runs the image from the USB drive, the image opens normally
    In the background, wallpaper.exe downloads and runs backdoor.ps1, granting the attacker remote access
    Persistence mechanisms ensure continued attacker access after reboot


Disclaimer
    This attack scenario was researched and tested in December 2024