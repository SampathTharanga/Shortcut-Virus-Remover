@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title Sampath Tharanga - USB Folder Recovery & Cleaner v2.0

:: 1. Check Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo [ERROR] Please run this script as Administrator.
    pause
    exit /b 1
)

color 0E
cls
echo ====================================================================
echo                        SAMPATH THARANGA (ST)
echo                  USB Folder Recovery ^& Cleaner v2.0
echo               https://github.com/SampathTharanga/
echo ====================================================================
echo  * Restores hidden/system folders and files on a removable drive
echo  * Removes common shortcut (.lnk) and script (.vbs/.wsf) malware
echo  * Protects system drive (C:) from accidental execution
echo ====================================================================
echo.

:ASK_DRIVE
set "DRV="
set /p "DRV=Enter target USB drive letter (e.g. E or F): "
set "DRV=!DRV::=!"
set "DRV=!DRV:~0,1!"

if "!DRV!"=="" (
    echo [ERROR] Drive letter cannot be empty.
    goto ASK_DRIVE
)

:: Convert to uppercase via simple check or PowerShell-free comparison
for %%L in (A B C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if /i "!DRV!"=="%%L" set "DRV=%%L"
)

if "!DRV!"=="C" (
    color 0C
    echo [BLOCKED] Running cleanup on C: is not allowed for safety.
    pause
    exit /b 1
)

if not exist "!DRV!:\" (
    color 0C
    echo [ERROR] Drive !DRV!: is not accessible or not inserted.
    goto ASK_DRIVE
)

echo.
echo [INFO] Target Drive: !DRV!:\
echo [TIP]  Make sure important files are already backed up.
pause

cls
color 0A
set "LOGFILE=%TEMP%\usb_cleaner_v2_!DRV!_%RANDOM%.log"
set "TARGET=!DRV!:\"

echo ====================================================================
echo Cleaning !TARGET! ... Please wait.
echo ====================================================================
echo USB Cleaner v2.0 Log - %date% %time% > "!LOGFILE!"
echo Target: !TARGET! >> "!LOGFILE!"
echo. >> "!LOGFILE!"

:: 2. Unhide all files and folders recursively
echo [1/4] Restoring hidden/system/read-only attributes...
attrib -h -r -s /s /d "!TARGET!*.*" >> "!LOGFILE!" 2>&1

:: 3. Remove shortcut viruses and common autorun/script droppers
echo [2/4] Removing .lnk shortcuts and autorun.inf...
if exist "!TARGET!autorun.inf" (
    attrib -h -r -s "!TARGET!autorun.inf" >nul 2>&1
    del /f /q "!TARGET!autorun.inf" >> "!LOGFILE!" 2>&1
)
del /f /q "!TARGET!*.lnk" >> "!LOGFILE!" 2>&1

:: 4. Remove suspicious script files in root (safe list)
echo [3/4] Removing suspicious root script files (.vbs, .vbe, .wsf, .jse)...
for %%E in (vbs vbe wsf jse) do (
    if exist "!TARGET!*.%%E" (
        del /f /q "!TARGET!*.%%E" >> "!LOGFILE!" 2>&1
    )
)

:: 5. List disguised folder.exe items for manual review (safer than blind delete)
echo [4/4] Checking for disguised folder executables (manual review)...
set "FOUND_EXE=0"
for /d %%D in ("!TARGET!*") do (
    set "DNAME=%%~nxD"
    if exist "!TARGET!!DNAME!.exe" (
        set "FOUND_EXE=1"
        echo [REVIEW] Found !TARGET!!DNAME!.exe ^(matching folder !DNAME!^) >> "!LOGFILE!"
        echo          Found: !DNAME!.exe
    )
)
if "!FOUND_EXE!"=="0" echo          No matching folder.exe disguises found.

echo.
color 0F
echo ====================================================================
echo Cleanup completed! Log saved to:
echo   !LOGFILE!
echo ====================================================================
echo.
echo Next steps:
echo  1. Open !TARGET! in File Explorer and verify your folders.
echo  2. Run a full antivirus scan on the drive and PC.
echo.
pause
endlocal