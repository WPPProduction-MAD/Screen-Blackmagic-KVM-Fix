


Problem

--> Our login screen appears on another monitor (e.g., a BlackMagic, Virtual, or Physical monitor) that we cannot see, making it difficult to log in.

Objective

- Duplicate screens before login (visible authentication screen).




Issues Encountered

- Certain applications, such as DisplayPlacer, cannot be launched from the login screen.

- The login process or GPOs are very restrictive and do not allow osascript to be called until a graphical user interface is available.

- The Windows keyboard does not support shortcuts such as Command + F1. 




Solution Implemented

- A system LaunchDaemon is used: /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist

- The daemon runs a compiled binary: /usr/local/scripts/mirror-displays

- The binary sends the Cmd+F1 combination at the HID (root) level, without relying on the GUI or Accessibility features.


Deployment files


- mirror-displays (binary)
- com.Hogarthww.mirror-boot.plist



Note


- mirror-displays.swift is NOT required on the client; it is only used to recompile the binary.

Client deployment steps:

1) Copy the files to the client (for example, to /tmp):
   - /tmp/mirror-displays
   - /tmp/com.Hogarthww.mirror-boot.plist

2) Install the binary:
   sudo mkdir -p /usr/local/scripts
   sudo mv /tmp/mirror-displays /usr/local/scripts/mirror-displays
   sudo chmod 755 /usr/local/scripts/mirror-displays

3) Install the daemon:
   sudo mv /tmp/com.Hogarthww.mirror-boot.plist /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist
   sudo chown root:wheel /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist
   sudo chmod 644 /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist

4) Start/restart the service:
   sudo launchctl bootout system /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist 2>/dev/null || true
   sudo launchctl bootstrap system /Library/LaunchDaemons/com.Hogarthww.mirror-boot.plist

5) Verify:
   sudo launchctl print system/com.Hogarthww.mirror-boot | head -n 40
   sudo tail -n 50 /var/log/com.Hogarthww.mirror-boot.stderr.log
   sudo tail -n 50 /var/log/com.Hogarthww.mirror-boot.stdout.log

6) Final test:
   sudo reboot


Expected result
When the computer boots up, the video output is duplicated on the login screen.
