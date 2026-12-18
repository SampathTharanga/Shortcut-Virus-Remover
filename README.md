# USB Folder Recovery & Cleaner v2.0

A safe Windows batch utility (`usb_cleaner_v2.bat`) designed to restore hidden, system, or read-only folders on removable USB drives, remove common shortcut (`.lnk`) and script-based droppers, and flag disguised `FolderName.exe` files for manual review without blind deletion.

**Author:** Sampath Tharanga (ST)  
**Repository:** [https://github.com/SampathTharanga/](https://github.com/SampathTharanga/)

---

## Features

- **Administrator Privilege Check:** Verifies elevated permissions before making drive modifications.
- **Drive Letter Validation & Safety Guard:** Prompts for a target removable drive letter, verifies accessibility, and blocks execution on `C:`.
- **Recursive Attribute Recovery:** Runs `attrib -h -r -s /s /d` across the target drive to unhide folders and files.
- **Shortcut & Autorun Cleanup:** Removes root `.lnk` shortcuts and `autorun.inf` when present.
- **Targeted Script Removal:** Deletes common root script droppers (`.vbs`, `.vbe`, `.wsf`, `.jse`).
- **False-Positive-Safe Executable Review:** Lists matching `FolderName.exe` items alongside folders for manual inspection instead of blindly deleting legitimate portable apps.
- **External Logging:** Writes logs to `%TEMP%` rather than leaving stray log files on the USB drive.

---

## Requirements

- Windows 10 or Windows 11
- Local Administrator privileges
- A connected removable USB flash drive (FAT32, exFAT, or NTFS)

---

## Usage

1. Download or clone `usb_cleaner_v2.bat` into a local folder on your PC (avoid running it directly from an infected USB drive).
2. Right-click `usb_cleaner_v2.bat` and select **Run as administrator**.
3. Enter the target USB drive letter (for example, `E` or `F`) when prompted.
4. Review the confirmation prompt and wait for the four cleanup steps to complete.
5. Open the drive in File Explorer to verify your restored folders, then note the log file path printed from `%TEMP%`.

---

## Safety & Limitations

- **Back Up First:** Always copy important visible or recoverable data to a separate, clean location before running cleanup scripts.
- **Do Not Click Shortcuts:** Avoid double-clicking `.lnk` files on an infected drive, as they may launch malware.
- **Not a Full Antivirus Replacement:** This script does not remove rootkits, kernel-level malware, browser/registry persistence on an infected host PC, or severe filesystem corruption (such as `RAW` drives). If shortcuts return after plugging into a PC, scan and clean the host system first.
- **Format as a Last Resort:** If suspicious hidden files or infections persist, verify your backup and format the USB drive (`exFAT` or `FAT32`) before restoring files.

---

## Changelog

### v2.0
- Replaced interactive `del /p` prompts and blind `%%f.exe` deletion with safer `.lnk`/script cleanup and manual `FolderName.exe` review.
- Added recursive `attrib` recovery (`/s /d`).
- Added administrator check, drive validation, and `C:` protection.
- Moved log output from the target drive root to `%TEMP%`.

### v1.0
- Initial batch script for basic folder attribute recovery and legacy cleanup prompts.

---

## Disclaimer

Provided for educational, administrative, and defensive recovery purposes. Review the script before execution and use it only on storage media you own or are authorized to maintain.