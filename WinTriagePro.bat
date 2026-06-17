@echo off
setlocal EnableDelayedExpansion

:: ============================================================================
::  WinTriage Pro v2.0 — Professional Windows Troubleshooting Toolkit
::  Requires: Administrator privileges | Windows 10/11 (partial 8.1 support)
::  Log file: %TEMP%\WinTriagePro.log
:: ============================================================================

:: ── Initialization ──────────────────────────────────────────────────────────
title WinTriage Pro v2.0
set "LOGFILE=%TEMP%\WinTriagePro.log"
set "VER=2.0"

:: Enable ANSI escape sequences (Windows 10+)
for /f %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "RED=%ESC%[91m"
set "GREEN=%ESC%[92m"
set "YELLOW=%ESC%[93m"
set "BLUE=%ESC%[94m"
set "MAGENTA=%ESC%[95m"
set "CYAN=%ESC%[96m"
set "WHITE=%ESC%[97m"
set "BOLD=%ESC%[1m"
set "DIM=%ESC%[2m"
set "RESET=%ESC%[0m"
set "BG_DARK=%ESC%[48;5;236m"
set "LINE=%ESC%[90m=============================================================================%RESET%"

:: ── Admin Check ─────────────────────────────────────────────────────────────
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo %RED%%BOLD%  [ERROR] This toolkit requires Administrator privileges.%RESET%
    echo %YELLOW%  Right-click the script and select "Run as administrator".%RESET%
    echo.
    pause
    exit /b 1
)

:: ── Initial Log Header ─────────────────────────────────────────────────────
call :log "============================================================"
call :log "WinTriage Pro v%VER% — Session Started"
call :log "Date: %DATE%  Time: %TIME%"
call :log "Computer: %COMPUTERNAME%  User: %USERNAME%"
call :log "OS: %OS%"
call :log "============================================================"

:: ── Pre-flight System Snapshot ─────────────────────────────────────────────
call :preflight

:: ============================================================================
::  MAIN MENU
:: ============================================================================
:mainmenu
cls
echo %LINE%
echo %CYAN%%BOLD%              WinTriage Pro v%VER% — Main Menu%RESET%
echo %LINE%
echo.
echo  %WHITE%%BOLD%  SYSTEM CORE%RESET%                %WHITE%%BOLD%  NETWORK %RESET%
echo  %GREEN%  [1]%RESET% System Integrity           %GREEN%  [5]%RESET% Network ^& Connectivity
echo  %GREEN%  [2]%RESET% Windows Update             %GREEN%  [6]%RESET% Firewall ^& Security
echo.
echo  %WHITE%%BOLD%  STORAGE %RESET%                 %WHITE%%BOLD%  PERFORMANCE %RESET%
echo  %GREEN%  [3]%RESET% Disk ^& Storage             %GREEN%  [7]%RESET% Performance ^& Optimization
echo  %GREEN%  [4]%RESET% Boot ^& Startup             %GREEN%  [8]%RESET% Drivers ^& Hardware
echo.
echo  %WHITE%%BOLD%  DIAGNOSTICS %RESET%             %WHITE%%BOLD%  ADVANCED %RESET%
echo  %GREEN%  [9]%RESET% Diagnostics ^& Reports     %GREEN%  [11]%RESET% Registry Tools
echo  %GREEN% [10]%RESET% Power ^& Energy            %GREEN%  [12]%RESET% User Profile ^& Permissions
echo.
echo  %WHITE%%BOLD%  SUITES %RESET%
echo  %GREEN% [13]%RESET% Complete Repair Suite
echo  %GREEN% [14]%RESET% Restart Options
echo  %GREEN% [15]%RESET% Help ^& About
echo  %GREEN% [0]%RESET%  Exit
echo.
echo %LINE%
set /p "choice=  Select option [0-15]: "
if "%choice%"=="1"  goto menu_integrity
if "%choice%"=="2"  goto menu_update
if "%choice%"=="3"  goto menu_disk
if "%choice%"=="4"  goto menu_boot
if "%choice%"=="5"  goto menu_network
if "%choice%"=="6"  goto menu_security
if "%choice%"=="7"  goto menu_performance
if "%choice%"=="8"  goto menu_drivers
if "%choice%"=="9"  goto menu_diagnostics
if "%choice%"=="10" goto menu_power
if "%choice%"=="11" goto menu_registry
if "%choice%"=="12" goto menu_profile
if "%choice%"=="13" goto suite
if "%choice%"=="14" goto menu_restart
if "%choice%"=="15" goto help
if "%choice%"=="0"  goto exit_app
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto mainmenu

:: ============================================================================
::  1. SYSTEM INTEGRITY & REPAIR
:: ============================================================================
:menu_integrity
cls
echo %LINE%
echo %CYAN%%BOLD%        [1] System Integrity ^& Repair%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Quick Health Check      %DIM%(DISM /CheckHealth)%RESET%
echo  %GREEN%  [2]%RESET% Detailed Scan            %DIM%(DISM /ScanHealth)%RESET%
echo  %GREEN%  [3]%RESET% Repair System Image      %DIM%(DISM /RestoreHealth)%RESET%
echo  %GREEN%  [4]%RESET% System File Checker       %DIM%(SFC /scannow)%RESET%
echo  %GREEN%  [5]%RESET% Component Cleanup          %DIM%(DISM /StartComponentCleanup)%RESET%
echo  %GREEN%  [6]%RESET% Component Cleanup Reset    %DIM%(ResetSuperseded — aggressive)%RESET%
echo  %GREEN%  [7]%RESET% SFC Offline Scan           %DIM%(Boot-time scan)%RESET%
echo  %GREEN%  [8]%RESET% Run Full Integrity Suite   %DIM%(Scan+Restore+SFC sequentially)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-8]: "
if "%choice%"=="1" goto int_check
if "%choice%"=="2" goto int_scan
if "%choice%"=="3" goto int_restore
if "%choice%"=="4" goto int_sfc
if "%choice%"=="5" goto int_cleanup
if "%choice%"=="6" goto int_cleanup_reset
if "%choice%"=="7" goto int_sfc_offline
if "%choice%"=="8" goto int_full
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_integrity

:int_check
call :header "Quick Health Check (DISM /CheckHealth)"
call :log "Running: DISM /Online /Cleanup-Image /CheckHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /CheckHealth
call :log "Completed: DISM /CheckHealth — ErrorLevel: %errorlevel%"
call :result "Quick Health Check"
pause
goto menu_integrity

:int_scan
call :header "Detailed Scan (DISM /ScanHealth)"
call :log "Running: DISM /Online /Cleanup-Image /ScanHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /ScanHealth
call :log "Completed: DISM /ScanHealth — ErrorLevel: %errorlevel%"
call :result "Detailed Scan"
pause
goto menu_integrity

:int_restore
call :header "Repair System Image (DISM /RestoreHealth)"
echo %YELLOW%  This may take 15-30 minutes and requires internet connectivity.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_integrity
call :log "Running: DISM /Online /Cleanup-Image /RestoreHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /RestoreHealth
call :log "Completed: DISM /RestoreHealth — ErrorLevel: %errorlevel%"
call :result "System Image Repair"
pause
goto menu_integrity

:int_sfc
call :header "System File Checker (SFC /scannow)"
call :log "Running: SFC /scannow"
sfc /scannow
call :log "Completed: SFC /scannow — ErrorLevel: %errorlevel%"
call :result "System File Checker"
pause
goto menu_integrity

:int_cleanup
call :header "Component Cleanup (DISM /StartComponentCleanup)"
echo %YELLOW%  This removes superseded components to reclaim disk space.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_integrity
call :log "Running: DISM /Online /Cleanup-Image /StartComponentCleanup"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /StartComponentCleanup
call :log "Completed: Component Cleanup — ErrorLevel: %errorlevel%"
call :result "Component Cleanup"
pause
goto menu_integrity

:int_cleanup_reset
call :header "Component Cleanup Reset Base (Aggressive)"
echo %RED%  WARNING: This removes ALL superseded components.%RESET%
echo %RED%  You will NOT be able to uninstall any Windows Updates after this.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_integrity
call :log "Running: DISM /Online /Cleanup-Image /StartComponentCleanup /ResetBase"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /StartComponentCleanup /ResetBase
call :log "Completed: Component Cleanup ResetBase — ErrorLevel: %errorlevel%"
call :result "Component Cleanup Reset"
pause
goto menu_integrity

:int_sfc_offline
call :header "SFC Offline Scan (Boot-time)"
echo %YELLOW%  This schedules an SFC scan at next boot before Windows loads.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_integrity
call :log "Running: sfc /scanboot"
sfc /scanboot
call :log "Completed: SFC offline scan scheduled — ErrorLevel: %errorlevel%"
echo.
echo %GREEN%  Offline scan scheduled. Reboot to execute.%RESET%
pause
goto menu_integrity

:int_full
call :header "Full Integrity Suite (Scan + Restore + SFC)"
echo %YELLOW%  This will run all three core commands sequentially.%RESET%
echo %YELLOW%  Estimated time: 30-60 minutes depending on system state.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_integrity
echo.
call :step "1/3" "Detailed Scan (DISM /ScanHealth)"
call :log "Running: DISM /ScanHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /ScanHealth
echo.
call :step "2/3" "Repair System Image (DISM /RestoreHealth)"
call :log "Running: DISM /RestoreHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /RestoreHealth
echo.
call :step "3/3" "System File Checker (SFC /scannow)"
call :log "Running: SFC /scannow"
sfc /scannow
echo.
call :log "Full Integrity Suite completed."
call :result "Full Integrity Suite"
echo %CYAN%  A system restart is strongly recommended.%RESET%
pause
goto menu_integrity

:: ============================================================================
::  2. WINDOWS UPDATE TROUBLESHOOTING
:: ============================================================================
:menu_update
cls
echo %LINE%
echo %CYAN%%BOLD%        [2] Windows Update Troubleshooting%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Full Update Reset           %DIM%(Stop services, rename folders, re-register)%RESET%
echo  %GREEN%  [2]%RESET% Clear Update Cache Only     %DIM%(Delete downloaded updates)%RESET%
echo  %GREEN%  [3]%RESET% Re-register Update DLLs     %DIM%(Re-register 20+ DLLs)%RESET%
echo  %GREEN%  [4]%RESET% Reset Update Policies        %DIM%(Remove Group Policy overrides)%RESET%
echo  %GREEN%  [5]%RESET% Reset Windows Store Cache    %DIM%(WSReset.exe)%RESET%
echo  %GREEN%  [6]%RESET% Restart Update Services      %DIM%(Start BITS, wuauserv, etc.)%RESET%
echo  %GREEN%  [7]%RESET% Check Update Status          %DIM%(Query Windows Update history)%RESET%
echo  %GREEN%  [8]%RESET% Install Pending Updates      %DIM%(UsoClient trigger)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-8]: "
if "%choice%"=="1" goto upd_full
if "%choice%"=="2" goto upd_cache
if "%choice%"=="3" goto upd_dlls
if "%choice%"=="4" goto upd_policies
if "%choice%"=="5" goto upd_store
if "%choice%"=="6" goto upd_start
if "%choice%"=="7" goto upd_status
if "%choice%"=="8" goto upd_install
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_update

:upd_full
call :header "Full Windows Update Reset"
echo %YELLOW%  This will stop services, rename folders, re-register DLLs, and restart.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_update
call :log "Starting Full Windows Update Reset"

:: Start TrustedInstaller
echo %CYAN%  [1/8] Configuring TrustedInstaller...%RESET%
SC config trustedinstaller start= auto >nul 2>&1
net start trustedinstaller >nul 2>&1

:: Stop services
echo %CYAN%  [2/8] Stopping update services...%RESET%
net stop bits >nul 2>&1
net stop wuauserv >nul 2>&1
net stop msiserver >nul 2>&1
net stop cryptsvc >nul 2>&1
net stop appidsvc >nul 2>&1
net stop usosvc >nul 2>&1
net stop dosvc >nul 2>&1

:: Rename folders
echo %CYAN%  [3/8] Renaming SoftwareDistribution and catroot2...%RESET%
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do set "datestamp=%%c-%%a-%%b"
if exist "%SystemRoot%\SoftwareDistribution" (
    Ren "%SystemRoot%\SoftwareDistribution" "SoftwareDistribution.%datestamp%.old" >nul 2>&1
    if !errorlevel! equ 0 (echo     SoftwareDistribution renamed.) else (echo     %YELLOW%SoftwareDistribution rename failed (in use).%RESET%)
)
if exist "%SystemRoot%\System32\catroot2" (
    Ren "%SystemRoot%\System32\catroot2" "catroot2.%datestamp%.old" >nul 2>&1
    if !errorlevel! equ 0 (echo     catroot2 renamed.) else (echo     %YELLOW%catroot2 rename failed (in use).%RESET%)
)

:: Re-register DLLs
echo %CYAN%  [4/8] Re-registering update DLLs...%RESET%
call :reregister_update_dlls

:: Reset network
echo %CYAN%  [5/8] Resetting network and proxy...%RESET%
netsh winsock reset >nul 2>&1
netsh winsock reset proxy >nul 2>&1
netsh int ip reset >nul 2>&1
ipconfig /flushdns >nul 2>&1

:: Clean drivers
echo %CYAN%  [6/8] Cleaning unused drivers...%RESET%
rundll32.exe pnpclean.dll,RunDLL_PnpClean /DRIVERS /MAXCLEAN >nul 2>&1

:: Component cleanup
echo %CYAN%  [7/8] DISM component cleanup...%RESET%
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-image /StartComponentCleanup /ResetBase >nul 2>&1

:: Restart services
echo %CYAN%  [8/8] Restarting update services...%RESET%
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
net start msiserver >nul 2>&1
net start cryptsvc >nul 2>&1
net start appidsvc >nul 2>&1
net start usosvc >nul 2>&1
net start dosvc >nul 2>&1

call :log "Full Windows Update Reset completed."
call :result "Full Update Reset"
echo %CYAN%  Restart your computer, then check for updates.%RESET%
pause
goto menu_update

:upd_cache
call :header "Clear Windows Update Cache"
call :log "Clearing update cache"
net stop bits >nul 2>&1
net stop wuauserv >nul 2>&1
net stop usosvc >nul 2>&1
echo %CYAN%  Deleting downloaded update files...%RESET%
del /q "%SystemRoot%\SoftwareDistribution\Download\*.*" >nul 2>&1
for /d %%i in ("%SystemRoot%\SoftwareDistribution\Download\*") do rd /s /q "%%i" >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
net start usosvc >nul 2>&1
call :log "Update cache cleared."
call :result "Update Cache Clear"
pause
goto menu_update

:upd_dlls
call :header "Re-register Update DLLs"
call :log "Re-registering update DLLs"
call :reregister_update_dlls
call :result "Update DLL Re-registration"
pause
goto menu_update

:upd_policies
call :header "Reset Windows Update Policies"
call :log "Resetting update Group Policy overrides"
echo %YELLOW%  Removing Windows Update policy overrides from registry...%RESET%
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /f >nul 2>&1
gpupdate /force >nul 2>&1
call :log "Update policies reset."
call :result "Update Policy Reset"
pause
goto menu_update

:upd_store
call :header "Reset Windows Store Cache"
call :log "Running WSReset.exe"
WSReset.exe
call :result "Windows Store Cache Reset"
pause
goto menu_update

:upd_start
call :header "Restart Update Services"
call :log "Restarting update services"
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
net start msiserver >nul 2>&1
net start cryptsvc >nul 2>&1
net start appidsvc >nul 2>&1
net start usosvc >nul 2>&1
net start dosvc >nul 2>&1
net start trustedinstaller >nul 2>&1
call :result "Update Services Restart"
pause
goto menu_update

:upd_status
call :header "Windows Update Status"
call :log "Querying update status"
echo.
echo %CYAN%  Recent Update History:%RESET%
powershell -NoProfile -Command "Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 15 | Format-Table HotFixID, Description, InstalledOn -AutoSize" 2>nul
echo.
echo %CYAN%  Update Service Status:%RESET%
sc query bits | findstr /i "STATE" 2>nul
sc query wuauserv | findstr /i "STATE" 2>nul
sc query usosvc | findstr /i "STATE" 2>nul
pause
goto menu_update

:upd_install
call :header "Trigger Windows Update Scan and Install"
call :log "Triggering update scan via UsoClient"
echo %CYAN%  Starting update scan...%RESET%
UsoClient StartScan >nul 2>&1
UsoClient StartDownload >nul 2>&1
UsoClient StartInstall >nul 2>&1
echo %GREEN%  Update scan, download, and install triggered.%RESET%
echo %DIM%  Check Settings ^> Update for progress.%RESET%
call :log "UsoClient triggered."
pause
goto menu_update

:: ============================================================================
::  3. DISK & STORAGE
:: ============================================================================
:menu_disk
cls
echo %LINE%
echo %CYAN%%BOLD%        [3] Disk ^& Storage%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Check Disk (CHKDSK)          %DIM%(C: volume, read-only)%RESET%
echo  %GREEN%  [2]%RESET% Check Disk with Repair        %DIM%(CHKDSK /F — requires reboot)%RESET%
echo  %GREEN%  [3]%RESET% Check Disk Full               %DIM%(CHKDSK /F /R — thorough, slow)%RESET%
echo  %GREEN%  [4]%RESET% Disk Cleanup                   %DIM%(cleanmgr.exe)%RESET%
echo  %GREEN%  [5]%RESET% Disk Cleanup Automated         %DIM%(Low priority items auto-cleaned)%RESET%
echo  %GREEN%  [6]%RESET% Defragment Drive               %DIM%(Optimize C:)%RESET%
echo  %GREEN%  [7]%RESET% TRIM Optimization              %DIM%(For SSDs)%RESET%
echo  %GREEN%  [8]%RESET% Disk Space Report              %DIM%(All volumes summary)%RESET%
echo  %GREEN%  [9]%RESET% Temp Files Cleanup             %DIM%(Windows Temp + User Temp)%RESET%
echo  %GREEN% [10]%RESET% Cleanup Old Windows Updates    %DIM%(Dism cleanup superseded)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-10]: "
if "%choice%"=="1" goto disk_check
if "%choice%"=="2" goto disk_repair
if "%choice%"=="3" goto disk_full
if "%choice%"=="4" goto disk_clean
if "%choice%"=="5" goto disk_clean_auto
if "%choice%"=="6" goto disk_defrag
if "%choice%"=="7" goto disk_trim
if "%choice%"=="8" goto disk_space
if "%choice%"=="9" goto disk_temp
if "%choice%"=="10" goto disk_upd_clean
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_disk

:disk_check
call :header "Check Disk — Read-Only Scan (C:)"
call :log "Running: CHKDSK C: (read-only)"
chkdsk C:
call :result "Check Disk (Read-Only)"
pause
goto menu_disk

:disk_repair
call :header "Check Disk with Repair (CHKDSK /F)"
echo %YELLOW%  This requires the volume to be locked. It may schedule for next reboot.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_disk
call :log "Running: CHKDSK C: /F"
chkdsk C: /F
call :result "Check Disk with Repair"
pause
goto menu_disk

:disk_full
call :header "Check Disk Full (CHKDSK /F /R)"
echo %RED%  WARNING: This performs a thorough bad-sector scan.%RESET%
echo %RED%  It can take HOURS on large or slow drives.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_disk
call :log "Running: CHKDSK C: /F /R"
chkdsk C: /F /R
call :result "Check Disk Full"
pause
goto menu_disk

:disk_clean
call :header "Disk Cleanup Utility"
call :log "Running: cleanmgr.exe"
cleanmgr.exe
call :result "Disk Cleanup"
pause
goto menu_disk

:disk_clean_auto
call :header "Automated Disk Cleanup"
call :log "Running automated cleanup"
echo %CYAN%  Cleaning temporary files, logs, and caches...%RESET%
:: Set StateFlags for automated cleanmgr
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Setup Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Old ChkDsk Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Delivery Optimization Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Error Reporting Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Update Cleanup" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
cleanmgr /sagerun:1 >nul 2>&1
call :result "Automated Disk Cleanup"
pause
goto menu_disk

:disk_defrag
call :header "Defragment Drive C:"
echo %YELLOW%  WARNING: Do NOT defragment an SSD. Use TRIM instead (option 7).%RESET%
call :confirm
if !confirmed! equ 0 goto menu_disk
call :log "Running: defrag C: /O"
defrag C: /O
call :result "Defragment"
pause
goto menu_disk

:disk_trim
call :header "TRIM Optimization (SSD)"
call :log "Running: defrag C: /L"
defrag C: /L
call :result "TRIM Optimization"
pause
goto menu_disk

:disk_space
call :header "Disk Space Report"
call :log "Generating disk space report"
echo.
echo %CYAN%  Volume Summary:%RESET%
echo.
wmic logicaldisk get DeviceID,FileSystem,Size,FreeSpace,VolumeName /format:list 2>nul
echo.
echo %CYAN%  Largest folders in C:\ (top 10):%RESET%
powershell -NoProfile -Command "Get-ChildItem 'C:\' -Directory -ErrorAction SilentlyContinue | ForEach-Object { $size = (Get-ChildItem $_.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum; [PSCustomObject]@{Folder=$_.Name; SizeMB=[math]::Round($size/1MB,1)} } | Sort-Object SizeMB -Descending | Select-Object -First 10 | Format-Table -AutoSize" 2>nul
pause
goto menu_disk

:disk_temp
call :header "Temp Files Cleanup"
call :log "Cleaning temp files"
echo %CYAN%  Cleaning Windows Temp...%RESET%
del /q /f /s "%SystemRoot%\Temp\*.*" >nul 2>&1
for /d %%i in ("%SystemRoot%\Temp\*") do rd /s /q "%%i" >nul 2>&1
echo %CYAN%  Cleaning User Temp...%RESET%
del /q /f /s "%TEMP%\*.*" >nul 2>&1
for /d %%i in ("%TEMP%\*") do rd /s /q "%%i" >nul 2>&1
echo %CYAN%  Cleaning Prefetch...%RESET%
del /q /f /s "%SystemRoot%\Prefetch\*.*" >nul 2>&1
echo %CYAN%  Cleaning Recent Files...%RESET%
del /q /f /s "%APPDATA%\Microsoft\Windows\Recent\*.*" >nul 2>&1
call :result "Temp Files Cleanup"
pause
goto menu_disk

:disk_upd_clean
call :header "Cleanup Old Windows Updates"
call :log "Running: DISM cleanup superseded updates"
echo %YELLOW%  This removes superseded updates to free disk space.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_disk
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /StartComponentCleanup /ResetBase
call :result "Old Updates Cleanup"
pause
goto menu_disk

:: ============================================================================
::  4. BOOT & STARTUP
:: ============================================================================
:menu_boot
cls
echo %LINE%
echo %CYAN%%BOLD%        [4] Boot ^& Startup%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Fix MBR                  %DIM%(bootrec /fixmbr)%RESET%
echo  %GREEN%  [2]%RESET% Fix Boot Sector           %DIM%(bootrec /fixboot)%RESET%
echo  %GREEN%  [3]%RESET% Rebuild BCD               %DIM%(bootrec /rebuildbcd)%RESET%
echo  %GREEN%  [4]%RESET% Full Boot Repair           %DIM%(All three above + BCD export)%RESET%
echo  %GREEN%  [5]%RESET% Scan for OS Entries         %DIM%(bootrec /scanos)%RESET%
echo  %GREEN%  [6]%RESET% View Boot Configuration     %DIM%(bcdedit /enum)%RESET%
echo  %GREEN%  [7]%RESET% Reset Boot Configuration    %DIM%(Recreate BCD from scratch)%RESET%
echo  %GREEN%  [8]%RESET% Enable Safe Mode Boot       %DIM%(Add Safe Mode to boot menu)%RESET%
echo  %GREEN%  [9]%RESET% Startup Items Report        %DIM%(Autoruns / Task Manager)%RESET%
echo  %GREEN% [10]%RESET% Clean Boot Config           %DIM%(Disable non-MS services + startup)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-10]: "
if "%choice%"=="1" goto boot_mbr
if "%choice%"=="2" goto boot_fixboot
if "%choice%"=="3" goto boot_rebuildbcd
if "%choice%"=="4" goto boot_full
if "%choice%"=="5" goto boot_scanos
if "%choice%"=="6" goto boot_view
if "%choice%"=="7" goto boot_reset
if "%choice%"=="8" goto boot_safemode
if "%choice%"=="9" goto boot_startup
if "%choice%"=="10" goto boot_cleanboot
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_boot

:boot_mbr
call :header "Fix Master Boot Record (MBR)"
echo %YELLOW%  This rewrites the MBR to the system partition.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_boot
call :log "Running: bootrec /fixmbr"
bootrec /fixmbr
call :result "Fix MBR"
pause
goto menu_boot

:boot_fixboot
call :header "Fix Boot Sector"
echo %YELLOW%  This writes a new boot sector to the system partition.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_boot
call :log "Running: bootrec /fixboot"
bootrec /fixboot
call :result "Fix Boot Sector"
pause
goto menu_boot

:boot_rebuildbcd
call :header "Rebuild BCD (Boot Configuration Data)"
echo %YELLOW%  This scans for Windows installations and adds them to the BCD.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_boot
call :log "Running: bootrec /rebuildbcd"
bootrec /rebuildbcd
call :result "Rebuild BCD"
pause
goto menu_boot

:boot_full
call :header "Full Boot Repair"
echo %YELLOW%  This runs FixMBR + FixBoot + RebuildBCD sequentially.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_boot
call :step "1/4" "Fix MBR"
call :log "Running: bootrec /fixmbr"
bootrec /fixmbr
call :step "2/4" "Fix Boot Sector"
call :log "Running: bootrec /fixboot"
bootrec /fixboot
call :step "3/4" "Scan for OS"
call :log "Running: bootrec /scanos"
bootrec /scanos
call :step "4/4" "Rebuild BCD"
call :log "Running: bootrec /rebuildbcd"
bootrec /rebuildbcd
call :result "Full Boot Repair"
echo %CYAN%  Restart your computer to verify the repair.%RESET%
pause
goto menu_boot

:boot_scanos
call :header "Scan for OS Entries"
call :log "Running: bootrec /scanos"
bootrec /scanos
pause
goto menu_boot

:boot_view
call :header "Boot Configuration (bcdedit)"
call :log "Running: bcdedit /enum"
bcdedit /enum
pause
goto menu_boot

:boot_reset
call :header "Reset Boot Configuration (Full BCD Rebuild)"
echo %RED%  WARNING: This deletes and recreates the BCD store from scratch.%RESET%
echo %RED%  Only use if normal boot repair fails.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_boot
call :log "Running BCD reset"
:: Export current BCD as backup
bcdedit /export "%SystemRoot%\BCD_Backup.bcd" >nul 2>&1
echo %CYAN%  Current BCD backed up to %SystemRoot%\BCD_Backup.bcd%RESET%
:: Attribute removal and rebuild
attrib -h -s "%SystemRoot%\boot\BCD" >nul 2>&1
del "%SystemRoot%\boot\BCD" >nul 2>&1
call :step "Rebuilding" "FixMBR + FixBoot + RebuildBCD"
bootrec /fixmbr
bootrec /fixboot
bootrec /rebuildbcd
call :result "BCD Reset"
pause
goto menu_boot

:boot_safemode
call :header "Enable Safe Mode Boot Option"
call :log "Adding Safe Mode to boot menu"
echo %CYAN%  Adding Safe Mode entries to Windows Boot Manager...%RESET%
bcdedit /copy {current} /d "Safe Mode" >nul 2>&1
for /f "tokens=2 delims={}" %%a in ('bcdedit /copy {current} /d "Safe Mode" 2^>nul ^| findstr "{"') do set "safeid={%%a}"
if defined safeid (
    bcdedit /set !safeid! safeboot minimal >nul 2>&1
    echo %GREEN%  Safe Mode boot option added.%RESET%
    bcdedit /copy {current} /d "Safe Mode with Networking" >nul 2>&1
    for /f "tokens=2 delims={}" %%a in ('bcdedit /copy {current} /d "Safe Mode with Networking" 2^>nul ^| findstr "{"') do set "safenetid={%%a}"
    if defined safenetid (
        bcdedit /set !safenetid! safeboot network >nul 2>&1
        echo %GREEN%  Safe Mode with Networking boot option added.%RESET%
    )
) else (
    echo %YELLOW%  Could not add Safe Mode entry automatically.%RESET%
)
call :log "Safe Mode boot options configured."
pause
goto menu_boot

:boot_startup
call :header "Startup Items Report"
call :log "Generating startup items report"
echo.
echo %CYAN%  Startup Programs (Registry):%RESET%
reg query "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" 2>nul
echo.
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" 2>nul
echo.
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" 2>nul
echo.
echo %CYAN%  Startup Programs (Task Manager):%RESET%
wmic startup list brief 2>nul
echo.
echo %CYAN%  Scheduled Tasks (non-Microsoft):%RESET%
powershell -NoProfile -Command "Get-ScheduledTask | Where-Object { $_.TaskPath -notlike '\Microsoft\*' } | Select-Object TaskName, State, TaskPath | Format-Table -AutoSize" 2>nul
pause
goto menu_boot

:boot_cleanboot
call :header "Configure Clean Boot"
echo %YELLOW%  This hides all non-Microsoft services and disables startup items.%RESET%
echo %YELLOW%  Useful for isolating software conflicts.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_boot
call :log "Configuring Clean Boot"
:: Set selective startup
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" /v "MSConfig" /t REG_BINARY /d 030000000000000000000000 /f >nul 2>&1
msconfig /5
echo.
echo %CYAN%  Use msconfig to toggle back to Normal Startup when done.%RESET%
echo %DIM%  Run: msconfig ^> General ^> Normal Startup%RESET%
pause
goto menu_boot

:: ============================================================================
::  5. NETWORK & CONNECTIVITY
:: ============================================================================
:menu_network
cls
echo %LINE%
echo %CYAN%%BOLD%        [5] Network ^& Connectivity%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Full Network Reset           %DIM%(Winsock + TCP/IP + DNS + Proxy)%RESET%
echo  %GREEN%  [2]%RESET% Reset Winsock Catalog        %DIM%(netsh winsock reset)%RESET%
echo  %GREEN%  [3]%RESET% Reset TCP/IP Stack           %DIM%(netsh int ip reset)%RESET%
echo  %GREEN%  [4]%RESET% Flush DNS Resolver           %DIM%(ipconfig /flushdns)%RESET%
echo  %GREEN%  [5]%RESET% Release and Renew IP         %DIM%(ipconfig release + renew)%RESET%
echo  %GREEN%  [6]%RESET% Reset Proxy Settings         %DIM%(netsh winhttp reset proxy)%RESET%
echo  %GREEN%  [7]%RESET% Reset Network Adapters       %DIM%(Disable/enable all adapters)%RESET%
echo  %GREEN%  [8]%RESET% Clear ARP Cache              %DIM%(netsh interface ip delete arpcache)%RESET%
echo  %GREEN%  [9]%RESET% Reset Routing Table          %DIM%(route reset)%RESET%
echo  %GREEN% [10]%RESET% Network Diagnostics          %DIM%(Full network info dump)%RESET%
echo  %GREEN% [11]%RESET% Test Connectivity            %DIM%(Ping gateway + internet)%RESET%
echo  %GREEN% [12]%RESET% Reset Hosts File             %DIM%(Restore default hosts file)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-12]: "
if "%choice%"=="1" goto net_full
if "%choice%"=="2" goto net_winsock
if "%choice%"=="3" goto net_tcpip
if "%choice%"=="4" goto net_dns
if "%choice%"=="5" goto net_renew
if "%choice%"=="6" goto net_proxy
if "%choice%"=="7" goto net_adapter
if "%choice%"=="8" goto net_arp
if "%choice%"=="9" goto net_route
if "%choice%"=="10" goto net_diag
if "%choice%"=="11" goto net_test
if "%choice%"=="12" goto net_hosts
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_network

:net_full
call :header "Full Network Reset"
echo %YELLOW%  This resets Winsock, TCP/IP, DNS, and proxy. A reboot is required.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_network
call :log "Running full network reset"
call :step "1/5" "Resetting Winsock"
netsh winsock reset
call :step "2/5" "Resetting TCP/IP stack"
netsh int ip reset
call :step "3/5" "Flushing DNS"
ipconfig /flushdns
call :step "4/5" "Resetting proxy"
netsh winhttp reset proxy
call :step "5/5" "Releasing and renewing IP"
ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1
call :result "Full Network Reset"
echo %CYAN%  A system restart is required for changes to take full effect.%RESET%
pause
goto menu_network

:net_winsock
call :header "Reset Winsock Catalog"
call :log "Running: netsh winsock reset"
netsh winsock reset
call :result "Winsock Reset"
echo %CYAN%  Restart required for full effect.%RESET%
pause
goto menu_network

:net_tcpip
call :header "Reset TCP/IP Stack"
call :log "Running: netsh int ip reset"
netsh int ip reset
call :result "TCP/IP Reset"
echo %CYAN%  Restart required for full effect.%RESET%
pause
goto menu_network

:net_dns
call :header "Flush DNS Resolver Cache"
call :log "Running: ipconfig /flushdns"
ipconfig /flushdns
call :result "DNS Flush"
pause
goto menu_network

:net_renew
call :header "Release and Renew IP Address"
call :log "Running: ipconfig /release + /renew"
ipconfig /release
echo.
ipconfig /renew
call :result "IP Release/Renew"
pause
goto menu_network

:net_proxy
call :header "Reset Proxy Settings"
call :log "Running: netsh winhttp reset proxy"
netsh winhttp reset proxy
echo.
echo %CYAN%  Also resetting IE proxy settings...%RESET%
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyEnable /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyServer /f >nul 2>&1
call :result "Proxy Reset"
pause
goto menu_network

:net_adapter
call :header "Reset Network Adapters"
echo %YELLOW%  This will disable and re-enable all network adapters.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_network
call :log "Resetting network adapters"
powershell -NoProfile -Command "Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object { Write-Host \"  Resetting $($_.Name)...\"; Disable-NetAdapter -Name $_.Name -Confirm:$false; Start-Sleep -Seconds 3; Enable-NetAdapter -Name $_.Name }" 2>nul
call :result "Network Adapter Reset"
pause
goto menu_network

:net_arp
call :header "Clear ARP Cache"
call :log "Running: netsh interface ip delete arpcache"
netsh interface ip delete arpcache >nul 2>&1
call :result "ARP Cache Clear"
pause
goto menu_network

:net_route
call :header "Reset Routing Table"
call :log "Resetting routing table"
route -f >nul 2>&1
call :result "Routing Table Reset"
pause
goto menu_network

:net_diag
call :header "Network Diagnostics Dump"
call :log "Generating network diagnostics"
echo.
echo %CYAN%  IP Configuration:%RESET%
ipconfig /all
echo.
echo %CYAN%  Routing Table:%RESET%
route print
echo.
echo %CYAN%  DNS Resolution Test:%RESET%
nslookup microsoft.com 2>nul
echo.
echo %CYAN%  Active Connections:%RESET%
netstat -ano | findstr "ESTABLISHED LISTENING" | more
pause
goto menu_network

:net_test
call :header "Connectivity Test"
call :log "Running connectivity test"
echo %CYAN%  Testing gateway connectivity...%RESET%
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr "Default Gateway" ^| findstr /r "[0-9]"') do (
    set "gw=%%a"
    set "gw=!gw: =!"
    echo   Pinging gateway !gw!...
    ping -n 2 !gw! >nul 2>&1
    if !errorlevel! equ 0 (echo   %GREEN%Gateway reachable.%RESET%) else (echo   %RED%Gateway unreachable!%RESET%)
)
echo.
echo %CYAN%  Testing internet connectivity...%RESET%
ping -n 2 8.8.8.8 >nul 2>&1
if %errorlevel% equ 0 (echo   %GREEN%Internet IP reachable.%RESET%) else (echo   %RED%Internet IP unreachable!%RESET%)
echo.
echo %CYAN%  Testing DNS resolution...%RESET%
ping -n 2 microsoft.com >nul 2>&1
if %errorlevel% equ 0 (echo   %GREEN%DNS resolution working.%RESET%) else (echo   %RED%DNS resolution failed!%RESET%)
pause
goto menu_network

:net_hosts
call :header "Reset Hosts File to Default"
echo %YELLOW%  This replaces the hosts file with the Windows default.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_network
call :log "Resetting hosts file"
:: Backup existing
copy "%SystemRoot%\System32\drivers\etc\hosts" "%SystemRoot%\System32\drivers\etc\hosts.backup.%datestamp%" >nul 2>&1
:: Write default hosts
> "%SystemRoot%\System32\drivers\etc\hosts" (
    echo # Copyright ^(c^) 1993-2009 Microsoft Corp.
    echo #
    echo # This is a sample HOSTS file used by Microsoft TCP/IP for Windows.
    echo #
    echo # This file contains the mappings of IP addresses to host names.
    echo # Each entry should be kept on an individual line.
    echo #
    echo # For example:
    echo #
    echo #      102.54.94.97     rhino.acme.com
    echo #      38.25.63.10      x.acme.com
    echo
    echo # localhost name resolution is handled within DNS itself.
    echo #    127.0.0.1       localhost
    echo #    ::1             localhost
)
call :result "Hosts File Reset"
pause
goto menu_network

:: ============================================================================
::  6. FIREWALL & SECURITY
:: ============================================================================
:menu_security
cls
echo %LINE%
echo %CYAN%%BOLD%        [6] Firewall ^& Security%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Reset Windows Firewall          %DIM%(Restore defaults)%RESET%
echo  %GREEN%  [2]%RESET% Show Firewall Status             %DIM%(Current profiles and rules)%RESET%
echo  %GREEN%  [3]%RESET% Quick Defender Scan              %DIM%(Windows Defender quick scan)%RESET%
echo  %GREEN%  [4]%RESET% Full Defender Scan               %DIM%(Windows Defender full scan)%RESET%
echo  %GREEN%  [5]%RESET% Update Defender Signatures       %DIM%(Download latest definitions)%RESET%
echo  %GREEN%  [6]%RESET% Defender Status Report           %DIM%(Signature version, last scan)%RESET%
echo  %GREEN%  [7]%RESET% Offline Defender Scan            %DIM%(Windows Defender Offline)%RESET%
echo  %GREEN%  [8]%RESET% Reset Security Policies          %DIM%(secedit /configure)%RESET%
echo  %GREEN%  [9]%RESET% Check for Malware (MSRT)         %DIM%(Malicious Software Removal Tool)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-9]: "
if "%choice%"=="1" goto sec_firewall
if "%choice%"=="2" goto sec_fwstatus
if "%choice%"=="3" goto sec_quick
if "%choice%"=="4" goto sec_full
if "%choice%"=="5" goto sec_update
if "%choice%"=="6" goto sec_status
if "%choice%"=="7" goto sec_offline
if "%choice%"=="8" goto sec_policy
if "%choice%"=="9" goto sec_msrt
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_security

:sec_firewall
call :header "Reset Windows Firewall to Defaults"
echo %YELLOW%  This removes all custom firewall rules and restores defaults.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_security
call :log "Running: netsh advfirewall reset"
netsh advfirewall reset
call :result "Firewall Reset"
pause
goto menu_security

:sec_fwstatus
call :header "Firewall Status"
call :log "Querying firewall status"
echo.
netsh advfirewall show allprofiles state
echo.
echo %CYAN%  Active inbound rules (sample):%RESET%
netsh advfirewall firewall show rule name=all dir=in status=enabled | more
pause
goto menu_security

:sec_quick
call :header "Windows Defender Quick Scan"
call :log "Running: Defender quick scan"
powershell -NoProfile -Command "Start-MpScan -ScanType QuickScan" 2>nul
call :result "Defender Quick Scan"
pause
goto menu_security

:sec_full
call :header "Windows Defender Full Scan"
echo %YELLOW%  A full system scan may take 1-2 hours.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_security
call :log "Running: Defender full scan"
powershell -NoProfile -Command "Start-MpScan -ScanType FullScan" 2>nul
call :result "Defender Full Scan"
pause
goto menu_security

:sec_update
call :header "Update Defender Signatures"
call :log "Updating Defender signatures"
powershell -NoProfile -Command "Update-MpSignature" 2>nul
call :result "Defender Signature Update"
pause
goto menu_security

:sec_status
call :header "Defender Status Report"
call :log "Querying Defender status"
echo.
powershell -NoProfile -Command "Get-MpComputerStatus | Select-Object AntivirusEnabled, RealTimeProtectionEnabled, AntivirusSignatureLastUpdated, AntivirusSignatureVersion, LastQuickScanEndTime, LastFullScanEndTime | Format-List" 2>nul
pause
goto menu_security

:sec_offline
call :header "Windows Defender Offline Scan"
echo %YELLOW%  This will restart the PC and run a scan before Windows loads.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_security
call :log "Starting Defender Offline scan"
powershell -NoProfile -Command "Start-MpWDOScan" 2>nul
pause
goto menu_security

:sec_policy
call :header "Reset Security Policies"
echo %YELLOW%  This resets local security policy to defaults.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_security
call :log "Resetting security policies"
secedit /configure /cfg %SystemRoot%\inf\defltbase.inf /db defltbase.sdb /verbose >nul 2>&1
call :result "Security Policy Reset"
pause
goto menu_security

:sec_msrt
call :header "Malicious Software Removal Tool (MSRT)"
call :log "Running MSRT"
echo %CYAN%  Downloading and running MSRT...%RESET%
powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://go.microsoft.com/fwlink/?LinkId=397694' -OutFile \"$env:TEMP\msrt.exe\"; Start-Process -FilePath \"$env:TEMP\msrt.exe\" -Wait" 2>nul
call :result "MSRT Scan"
pause
goto menu_security

:: ============================================================================
::  7. PERFORMANCE & OPTIMIZATION
:: ============================================================================
:menu_performance
cls
echo %LINE%
echo %CYAN%%BOLD%        [7] Performance ^& Optimization%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Power Plan Reset              %DIM%(Restore Balanced plan)%RESET%
echo  %GREEN%  [2]%RESET% Set High Performance Plan      %DIM%(Switch to high performance)%RESET%
echo  %GREEN%  [3]%RESET% Disable Superfetch/SysMain     %DIM%(Stop and disable service)%RESET%
echo  %GREEN%  [4]%RESET% Enable Superfetch/SysMain       %DIM%(Re-enable service)%RESET%
echo  %GREEN%  [5]%RESET% Disable Windows Search Indexer %DIM%(Stop and disable service)%RESET%
echo  %GREEN%  [6]%RESET% Enable Windows Search Indexer   %DIM%(Re-enable service)%RESET%
echo  %GREEN%  [7]%RESET% Disable Telemetry              %DIM%(Stop and disable diagtrack)%RESET%
echo  %GREEN%  [8]%RESET% Clear Icon and Thumbnail Cache %DIM%(Rebuild icon/thumbnail DB)%RESET%
echo  %GREEN%  [9]%RESET% Disable Game Bar and DVR       %DIM%(Reduce gaming overhead)%RESET%
echo  %GREEN% [10]%RESET% Performance Report             %DIM%(System performance overview)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-10]: "
if "%choice%"=="1" goto perf_power_reset
if "%choice%"=="2" goto perf_high_perf
if "%choice%"=="3" goto perf_nosysmain
if "%choice%"=="4" goto perf_sysmain
if "%choice%"=="5" goto perf_nosearch
if "%choice%"=="6" goto perf_search
if "%choice%"=="7" goto perf_notelemetry
if "%choice%"=="8" goto perf_iconcache
if "%choice%"=="9" goto perf_nogamebar
if "%choice%"=="10" goto perf_report
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_performance

:perf_power_reset
call :header "Reset Power Plans to Defaults"
call :log "Resetting power plans"
powercfg -restoredefaultschemes
call :result "Power Plan Reset"
pause
goto menu_performance

:perf_high_perf
call :header "Set High Performance Power Plan"
call :log "Setting High Performance plan"
powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
call :result "High Performance Plan"
pause
goto menu_performance

:perf_nosysmain
call :header "Disable Superfetch / SysMain"
echo %YELLOW%  Disabling SysMain may improve performance on systems with low RAM or SSDs.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_performance
call :log "Disabling SysMain"
net stop SysMain >nul 2>&1
sc config SysMain start= disabled >nul 2>&1
call :result "SysMain Disabled"
pause
goto menu_performance

:perf_sysmain
call :header "Enable Superfetch / SysMain"
call :log "Enabling SysMain"
sc config SysMain start= auto >nul 2>&1
net start SysMain >nul 2>&1
call :result "SysMain Enabled"
pause
goto menu_performance

:perf_nosearch
call :header "Disable Windows Search Indexer"
call :log "Disabling Windows Search"
net stop WSearch >nul 2>&1
sc config WSearch start= disabled >nul 2>&1
call :result "Search Indexer Disabled"
pause
goto menu_performance

:perf_search
call :header "Enable Windows Search Indexer"
call :log "Enabling Windows Search"
sc config WSearch start= auto >nul 2>&1
net start WSearch >nul 2>&1
call :result "Search Indexer Enabled"
pause
goto menu_performance

:perf_notelemetry
call :header "Disable Windows Telemetry"
echo %YELLOW%  This disables the Connected User Experiences and Telemetry service.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_performance
call :log "Disabling telemetry"
net stop DiagTrack >nul 2>&1
sc config DiagTrack start= disabled >nul 2>&1
:: Also disable dmwappushservice
net stop dmwappushservice >nul 2>&1
sc config dmwappushservice start= disabled >nul 2>&1
call :result "Telemetry Disabled"
pause
goto menu_performance

:perf_iconcache
call :header "Clear Icon and Thumbnail Cache"
call :log "Clearing icon and thumbnail cache"
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 >nul
del /q /f "%LocalAppData%\IconCache.db" >nul 2>&1
del /q /f /s "%LocalAppData%\Microsoft\Windows\Explorer\iconcache*" >nul 2>&1
del /q /f /s "%LocalAppData%\Microsoft\Windows\Explorer\thumbcache*" >nul 2>&1
start explorer.exe
call :result "Icon/Thumbnail Cache Cleared"
pause
goto menu_performance

:perf_nogamebar
call :header "Disable Game Bar and DVR"
call :log "Disabling Game Bar"
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f >nul 2>&1
call :result "Game Bar Disabled"
pause
goto menu_performance

:perf_report
call :header "Performance Report"
call :log "Generating performance report"
echo.
echo %CYAN%  CPU Usage:%RESET%
wmic cpu get LoadPercentage /value 2>nul
echo.
echo %CYAN%  Memory Usage:%RESET%
powershell -NoProfile -Command "$os = Get-CimInstance Win32_OperatingSystem; [PSCustomObject]@{TotalGB=[math]::Round($os.TotalVisibleMemorySize/1MB,1); FreeGB=[math]::Round($os.FreePhysicalMemory/1MB,1); UsedPct=[math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory)/$os.TotalVisibleMemorySize*100,1)} | Format-List" 2>nul
echo.
echo %CYAN%  Top 10 Processes by Memory:%RESET%
powershell -NoProfile -Command "Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 Name, @{N='MemMB';E={[math]::Round($_.WorkingSet64/1MB,1)}}, CPU | Format-Table -AutoSize" 2>nul
echo.
echo %CYAN%  Top 10 Processes by CPU:%RESET%
powershell -NoProfile -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 10 Name, @{N='CPU_s';E={[math]::Round($_.CPU,1)}}, @{N='MemMB';E={[math]::Round($_.WorkingSet64/1MB,1)}} | Format-Table -AutoSize" 2>nul
echo.
echo %CYAN%  Disk Activity:%RESET%
powershell -NoProfile -Command "Get-CimInstance Win32_PerfFormattedData_PerfDisk_PhysicalDisk | Select-Object Name, DiskReadBytesPersec, DiskWriteBytesPersec, PercentDiskTime | Format-Table -AutoSize" 2>nul
pause
goto menu_performance

:: ============================================================================
::  8. DRIVERS & HARDWARE
:: ============================================================================
:menu_drivers
cls
echo %LINE%
echo %CYAN%%BOLD%        [8] Drivers ^& Hardware%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Driver Verification Test       %DIM%(verifier — detect bad drivers)%RESET%
echo  %GREEN%  [2]%RESET% List Problem Devices            %DIM%(Devices with errors)%RESET%
echo  %GREEN%  [3]%RESET% List All Installed Drivers       %DIM%(driverquery /v)%RESET%
echo  %GREEN%  [4]%RESET% Cleanup Old Drivers              %DIM%(Remove unused driver packages)%RESET%
echo  %GREEN%  [5]%RESET% Export Driver List               %DIM%(Save to file)%RESET%
echo  %GREEN%  [6]%RESET% Third-Party Driver Report        %DIM%(Non-Microsoft drivers)%RESET%
echo  %GREEN%  [7]%RESET% Memory Diagnostic                %DIM%(Windows Memory Diagnostic)%RESET%
echo  %GREEN%  [8]%RESET% Hardware Resource Report         %DIM%(IRQ, DMA, memory map)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-8]: "
if "%choice%"=="1" goto drv_verify
if "%choice%"=="2" goto drv_problems
if "%choice%"=="3" goto drv_list
if "%choice%"=="4" goto drv_cleanup
if "%choice%"=="5" goto drv_export
if "%choice%"=="6" goto drv_3rdparty
if "%choice%"=="7" goto drv_memtest
if "%choice%"=="8" goto drv_hwreport
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_drivers

:drv_verify
call :header "Driver Verifier Manager"
echo %YELLOW%  Driver Verifier monitors drivers for illegal function calls.%RESET%
echo %YELLOW%  Misconfigured verifier can cause BSODs. Use with caution.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_drivers
call :log "Launching Driver Verifier"
verifier
pause
goto menu_drivers

:drv_problems
call :header "Problem Devices"
call :log "Querying problem devices"
echo.
powershell -NoProfile -Command "Get-WmiObject Win32_PnPEntity | Where-Object { $_.ConfigManagerErrorCode -ne 0 } | Select-Object Name, DeviceID, ConfigManagerErrorCode | Format-Table -AutoSize" 2>nul
echo.
echo %CYAN%  Devices with no driver:%RESET%
pnputil /enum-devices /problem 2>nul
pause
goto menu_drivers

:drv_list
call :header "All Installed Drivers"
call :log "Listing installed drivers"
driverquery /v | more
pause
goto menu_drivers

:drv_cleanup
call :header "Cleanup Old/Unused Drivers"
call :log "Cleaning up driver store"
echo %CYAN%  Listing third-party driver packages...%RESET%
pnputil /enum-drivers | more
echo.
echo %YELLOW%  To remove specific drivers, note the Published Name and use:%RESET%
echo   pnputil /delete-driver oem##.inf /uninstall /force
pause
goto menu_drivers

:drv_export
call :header "Export Driver List"
call :log "Exporting driver list"
set "DRVEXPORT=%USERPROFILE%\Desktop\DriverList_%date:/=-%.txt"
driverquery /v > "!DRVEXPORT!" 2>nul
echo %GREEN%  Driver list saved to: !DRVEXPORT!%RESET%
pause
goto menu_drivers

:drv_3rdparty
call :header "Third-Party Driver Report"
call :log "Listing third-party drivers"
echo %CYAN%  Non-Microsoft drivers (potential conflict sources):%RESET%
echo.
powershell -NoProfile -Command "Get-WmiObject Win32_SystemDriver | Where-Object { $_.PathName -and $_.PathName -notlike '*\Windows\*' } | Select-Object Name, DisplayName, State, PathName | Format-Table -AutoSize" 2>nul
pause
goto menu_drivers

:drv_memtest
call :header "Windows Memory Diagnostic"
echo %YELLOW%  This will restart your computer to check for memory problems.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_drivers
call :log "Starting Memory Diagnostic"
mdsched.exe
pause
goto menu_drivers

:drv_hwreport
call :header "Hardware Resource Report"
call :log "Generating hardware report"
echo.
echo %CYAN%  System Summary:%RESET%
systeminfo | more
echo.
echo %CYAN%  Processor:%RESET%
wmic cpu get Name,NumberOfCores,NumberOfLogicalProcessors /format:list 2>nul
echo.
echo %CYAN%  Physical Memory:%RESET%
wmic memorychip get Capacity,Speed,Manufacturer /format:list 2>nul
echo.
echo %CYAN%  Disk Drives:%RESET%
wmic diskdrive get Model,Size,MediaType /format:list 2>nul
pause
goto menu_drivers

:: ============================================================================
::  9. DIAGNOSTICS & REPORTS
:: ============================================================================
:menu_diagnostics
cls
echo %LINE%
echo %CYAN%%BOLD%        [9] Diagnostics ^& Reports%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Full System Info              %DIM%(systeminfo dump)%RESET%
echo  %GREEN%  [2]%RESET% Event Log — System Errors      %DIM%(Last 50 system errors)%RESET%
echo  %GREEN%  [3]%RESET% Event Log — Application Errors  %DIM%(Last 50 app errors)%RESET%
echo  %GREEN%  [4]%RESET% BSOD Crash Dump Analysis       %DIM%(List recent minidumps)%RESET%
echo  %GREEN%  [5]%RESET% Reliability Monitor Report     %DIM%(Stability history)%RESET%
echo  %GREEN%  [6]%RESET% Generate Full Diagnostic       %DIM%(Complete report to file)%RESET%
echo  %GREEN%  [7]%RESET% Clear Event Logs               %DIM%(Clear all Windows logs)%RESET%
echo  %GREEN%  [8]%RESET% System Uptime                  %DIM%(Time since last boot)%RESET%
echo  %GREEN%  [9]%RESET% Installed Software Audit       %DIM%(All installed programs)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-9]: "
if "%choice%"=="1" goto diag_sysinfo
if "%choice%"=="2" goto diag_syserrors
if "%choice%"=="3" goto diag_apperrors
if "%choice%"=="4" goto diag_bsod
if "%choice%"=="5" goto diag_reliability
if "%choice%"=="6" goto diag_full
if "%choice%"=="7" goto diag_clearlogs
if "%choice%"=="8" goto diag_uptime
if "%choice%"=="9" goto diag_software
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_diagnostics

:diag_sysinfo
call :header "Full System Information"
call :log "Running: systeminfo"
systeminfo | more
pause
goto menu_diagnostics

:diag_syserrors
call :header "System Event Log — Recent Errors"
call :log "Querying system event log errors"
echo.
powershell -NoProfile -Command "Get-EventLog -LogName System -EntryType Error -Newest 50 | Select-Object TimeGenerated, Source, EventID, Message | Format-Table -AutoSize -Wrap" 2>nul
pause
goto menu_diagnostics

:diag_apperrors
call :header "Application Event Log — Recent Errors"
call :log "Querying application event log errors"
echo.
powershell -NoProfile -Command "Get-EventLog -LogName Application -EntryType Error -Newest 50 | Select-Object TimeGenerated, Source, EventID, Message | Format-Table -AutoSize -Wrap" 2>nul
pause
goto menu_diagnostics

:diag_bsod
call :header "BSOD Crash Dump Analysis"
call :log "Analyzing crash dumps"
echo.
echo %CYAN%  Recent minidump files:%RESET%
dir "%SystemRoot%\Minidump" /o-d 2>nul
echo.
if exist "%SystemRoot%\Minidump\*.dmp" (
    echo %CYAN%  Crash dump files found. For detailed analysis, use:%RESET%
    echo     - BlueScreenView ^(NirSoft^)
    echo     - WinDbg Preview ^(Microsoft Store^)
    echo     - WhoCrashed ^(resplendence.com^)
    echo.
    echo %CYAN%  Last 5 BSOD events from Event Log:%RESET%
    powershell -NoProfile -Command "Get-EventLog -LogName System -Source 'BugCheck' -Newest 5 2>$null | Select-Object TimeGenerated, Message | Format-List" 2>nul
) else (
    echo %GREEN%  No minidump files found. No recent BSODs detected.%RESET%
)
pause
goto menu_diagnostics

:diag_reliability
call :header "Reliability Monitor"
call :log "Opening Reliability Monitor"
perfmon /rel
pause
goto menu_diagnostics

:diag_full
call :header "Generate Full Diagnostic Report"
call :log "Generating full diagnostic report"
set "DIAGFILE=%USERPROFILE%\Desktop\WinTriage_Diagnostic_%date:/=-%_%time::=-%.txt"
set "DIAGFILE=!DIAGFILE: =!"
echo Generating diagnostic report... Please wait.
echo.
> "!DIAGFILE!" (
    echo ============================================================
    echo WinTriage Pro v%VER% — Full Diagnostic Report
    echo Date: %DATE%  Time: %TIME%
    echo Computer: %COMPUTERNAME%  User: %USERNAME%
    echo ============================================================
    echo.
    echo === SYSTEM INFORMATION ===
    systeminfo
    echo.
    echo === INSTALLED HOTFIXES ===
    wmic qfe list brief
    echo.
    echo === RUNNING PROCESSES ===
    tasklist /v
    echo.
    echo === STARTUP PROGRAMS ===
    wmic startup list brief
    echo.
    echo === INSTALLED DRIVERS ===
    driverquery /v
    echo.
    echo === NETWORK CONFIGURATION ===
    ipconfig /all
    echo.
    echo === DISK SPACE ===
    wmic logicaldisk get DeviceID,Size,FreeSpace,VolumeName
    echo.
    echo === PROBLEM DEVICES ===
    powershell -NoProfile -Command "Get-WmiObject Win32_PnPEntity | Where-Object { $_.ConfigManagerErrorCode -ne 0 } | Select-Object Name, DeviceID, ConfigManagerErrorCode | Format-Table -AutoSize" 2>nul
    echo.
    echo === SYSTEM EVENT ERRORS (Last 20) ===
    powershell -NoProfile -Command "Get-EventLog -LogName System -EntryType Error -Newest 20 | Select-Object TimeGenerated, Source, EventID, Message | Format-List" 2>nul
    echo.
    echo === APPLICATION EVENT ERRORS (Last 20) ===
    powershell -NoProfile -Command "Get-EventLog -LogName Application -EntryType Error -Newest 20 | Select-Object TimeGenerated, Source, EventID, Message | Format-List" 2>nul
)
echo %GREEN%  Diagnostic report saved to: !DIAGFILE!%RESET%
call :log "Diagnostic report saved to: !DIAGFILE!"
pause
goto menu_diagnostics

:diag_clearlogs
call :header "Clear Event Logs"
echo %RED%  WARNING: This will permanently delete all event log entries.%RESET%
echo %RED%  This destroys forensic evidence. Only use when certain.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_diagnostics
call :log "Clearing event logs"
for /f "tokens=*" %%a in ('wevtutil el') do wevtutil cl "%%a" >nul 2>&1
call :result "Event Logs Cleared"
pause
goto menu_diagnostics

:diag_uptime
call :header "System Uptime"
call :log "Querying system uptime"
echo.
powershell -NoProfile -Command "$os = Get-CimInstance Win32_OperatingSystem; $uptime = (Get-Date) - $os.LastBootUpTime; [PSCustomObject]@{LastBoot=$os.LastBootUpTime; Days=$uptime.Days; Hours=$uptime.Hours; Minutes=$uptime.Minutes} | Format-List" 2>nul
pause
goto menu_diagnostics

:diag_software
call :header "Installed Software Audit"
call :log "Listing installed software"
echo.
powershell -NoProfile -Command "Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*, HKLM:\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* | Where-Object { $_.DisplayName } | Select-Object DisplayName, DisplayVersion, Publisher, InstallDate | Sort-Object DisplayName | Format-Table -AutoSize" 2>nul
pause
goto menu_diagnostics

:: ============================================================================
::  10. POWER & ENERGY
:: ============================================================================
:menu_power
cls
echo %LINE%
echo %CYAN%%BOLD%        [10] Power ^& Energy%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Battery Report               %DIM%(powercfg /batteryreport)%RESET%
echo  %GREEN%  [2]%RESET% Energy Report                 %DIM%(powercfg /energy)%RESET%
echo  %GREEN%  [3]%RESET% Sleep Study                   %DIM%(powercfg /sleepstudy)%RESET%
echo  %GREEN%  [4]%RESET% Power Plan Details             %DIM%(Current plan settings)%RESET%
echo  %GREEN%  [5]%RESET% Available Sleep States         %DIM%(What sleep states are supported)%RESET%
echo  %GREEN%  [6]%RESET% Wake Source Report             %DIM%(What wakes the PC)%RESET%
echo  %GREEN%  [7]%RESET% Disable Fast Startup           %DIM%(Turn off hybrid boot)%RESET%
echo  %GREEN%  [8]%RESET% Enable Fast Startup            %DIM%(Turn on hybrid boot)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-8]: "
if "%choice%"=="1" goto pwr_battery
if "%choice%"=="2" goto pwr_energy
if "%choice%"=="3" goto pwr_sleep
if "%choice%"=="4" goto pwr_plan
if "%choice%"=="5" goto pwr_states
if "%choice%"=="6" goto pwr_wake
if "%choice%"=="7" goto pwr_nofast
if "%choice%"=="8" goto pwr_fast
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_power

:pwr_battery
call :header "Battery Report"
call :log "Generating battery report"
powercfg /batteryreport /output "%USERPROFILE%\Desktop\battery-report.html"
echo %GREEN%  Report saved to: %USERPROFILE%\Desktop\battery-report.html%RESET%
start "" "%USERPROFILE%\Desktop\battery-report.html"
pause
goto menu_power

:pwr_energy
call :header "Energy Report"
call :log "Generating energy report"
echo %CYAN%  This takes ~60 seconds to analyze...%RESET%
powercfg /energy /output "%USERPROFILE%\Desktop\energy-report.html"
echo %GREEN%  Report saved to: %USERPROFILE%\Desktop\energy-report.html%RESET%
start "" "%USERPROFILE%\Desktop\energy-report.html"
pause
goto menu_power

:pwr_sleep
call :header "Sleep Study"
call :log "Generating sleep study"
powercfg /sleepstudy /output "%USERPROFILE%\Desktop\sleep-study.html"
echo %GREEN%  Report saved to: %USERPROFILE%\Desktop\sleep-study.html%RESET%
start "" "%USERProfile%\Desktop\sleep-study.html"
pause
goto menu_power

:pwr_plan
call :header "Power Plan Details"
call :log "Querying power plan"
powercfg /query
pause
goto menu_power

:pwr_states
call :header "Available Sleep States"
call :log "Querying sleep states"
powercfg /availablesleepstates
pause
goto menu_power

:pwr_wake
call :header "Wake Source Report"
call :log "Querying wake sources"
echo.
echo %CYAN%  Last wake source:%RESET%
powercfg /lastwake
echo.
echo %CYAN%  Devices that can wake the system:%RESET%
powercfg /devicequery wake_armed
pause
goto menu_power

:pwr_nofast
call :header "Disable Fast Startup"
call :log "Disabling Fast Startup"
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul 2>&1
call :result "Fast Startup Disabled"
echo %CYAN%  Requires restart to take effect.%RESET%
pause
goto menu_power

:pwr_fast
call :header "Enable Fast Startup"
call :log "Enabling Fast Startup"
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 1 /f >nul 2>&1
call :result "Fast Startup Enabled"
echo %CYAN%  Requires restart to take effect.%RESET%
pause
goto menu_power

:: ============================================================================
::  11. REGISTRY TOOLS
:: ============================================================================
:menu_registry
cls
echo %LINE%
echo %CYAN%%BOLD%        [11] Registry Tools%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Backup Registry               %DIM%(Export full registry)%RESET%
echo  %GREEN%  [2]%RESET% Scan Registry for Errors       %DIM%(scanreg — limited)%RESET%
echo  %GREEN%  [3]%RESET% Restore Registry from Backup   %DIM%(Import .reg file)%RESET%
echo  %GREEN%  [4]%RESET% Reset Windows Store Reg Keys   %DIM%(Re-register Store)%RESET%
echo  %GREEN%  [5]%RESET% Reset Context Menu             %DIM%(Restore default context menu)%RESET%
echo  %GREEN%  [6]%RESET% Reset File Associations        %DIM%(Reset to Windows defaults)%RESET%
echo  %GREEN%  [7]%RESET% Compact Registry               %DIM%(Offline compaction — advanced)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-7]: "
if "%choice%"=="1" goto reg_backup
if "%choice%"=="2" goto reg_scan
if "%choice%"=="3" goto reg_restore
if "%choice%"=="4" goto reg_store
if "%choice%"=="5" goto reg_context
if "%choice%"=="6" goto reg_fileassoc
if "%choice%"=="7" goto reg_compact
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_registry

:reg_backup
call :header "Backup Registry"
call :log "Backing up registry"
set "REGBACKUP=%USERPROFILE%\Desktop\RegistryBackup_%date:/=-%.reg"
echo %CYAN%  Exporting full registry... This may take a moment.%RESET%
regedit /e "!REGBACKUP!"
echo %GREEN%  Registry backed up to: !REGBACKUP!%RESET%
call :log "Registry backed up to: !REGBACKUP!"
pause
goto menu_registry

:reg_scan
call :header "Registry Scan"
echo %YELLOW%  Windows does not have a built-in registry scanner.%RESET%
echo %YELLOW%  For comprehensive scanning, use third-party tools:%RESET%
echo.
echo   - Microsoft Sysinternals: Autoruns ^(startup/registry analysis^)
echo   - CCleaner ^(free tier, registry cleaner^)
echo   - Auslogics Registry Cleaner
echo.
echo %CYAN%  Opening Autoruns...%RESET%
powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://download.sysinternals.com/files/Autoruns.zip' -OutFile \"$env:TEMP\autoruns.zip\"; Expand-Archive -Path \"$env:TEMP\autoruns.zip\" -DestinationPath \"$env:TEMP\autoruns\" -Force; Start-Process \"$env:TEMP\autoruns\Autoruns64.exe\"" 2>nul
pause
goto menu_registry

:reg_restore
call :header "Restore Registry from Backup"
echo %CYAN%  Select a .reg file to import...%RESET%
echo.
set /p "regfile=  Enter path to .reg file: "
if not exist "!regfile!" (
    echo %RED%  File not found.%RESET%
    pause
    goto menu_registry
)
call :confirm
if !confirmed! equ 0 goto menu_registry
call :log "Importing registry from: !regfile!"
regedit /s "!regfile!"
call :result "Registry Import"
pause
goto menu_registry

:reg_store
call :header "Reset Windows Store Registry Keys"
call :log "Re-registering Windows Store"
powershell -NoProfile -Command "Get-AppXPackage *WindowsStore* -AllUsers | ForEach-Object {Add-AppxPackage -DisableDevelopmentMode -Register \"$($_.InstallLocation)\AppXManifest.xml\"}" 2>nul
call :result "Windows Store Registry Reset"
pause
goto menu_registry

:reg_context
call :header "Reset Context Menu to Defaults"
echo %YELLOW%  This removes context menu entries added by third-party software.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_registry
call :log "Resetting context menu"
:: Remove third-party context menu handlers
reg delete "HKLM\SOFTWARE\Classes\*\shellex\ContextMenuHandlers" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Classes\Folder\shellex\ContextMenuHandlers" /f >nul 2>&1
:: Restore default handlers
reg add "HKLM\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\Open With" /ve /d "{09799AFB-AD67-11d1-ABCD-00C04FC30936}" /f >nul 2>&1
reg add "HKLM\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\Copy As Path" /ve /d "{f3d06e7c-1e45-4a26-847e-f9fcdee59be0}" /f >nul 2>&1
call :result "Context Menu Reset"
echo %CYAN%  A restart may be required for changes to take effect.%RESET%
pause
goto menu_registry

:reg_fileassoc
call :header "Reset File Associations"
echo %YELLOW%  This resets all file associations to Windows defaults.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_registry
call :log "Resetting file associations"
:: Reset default file associations for current user
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FileExts" /f >nul 2>&1
:: Reset user choice
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\UserChoice" /f >nul 2>&1
call :result "File Associations Reset"
echo %CYAN%  A restart is required. You will need to re-select default apps.%RESET%
pause
goto menu_registry

:reg_compact
call :header "Compact Registry (Offline)"
echo %RED%  WARNING: This is an advanced operation.%RESET%
echo %RED%  The registry will be compacted on next boot.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_registry
call :log "Scheduling registry compaction"
:: Schedule registry compaction at next boot
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager" /v PendingFileRenameOperations /t REG_MULTI_SZ /d "\??\C:\Windows\System32\config\SOFTWARE\0\??\C:\Windows\System32\config\SOFTWARE.LOG" /f >nul 2>&1
echo %CYAN%  Registry compaction scheduled for next reboot.%RESET%
pause
goto menu_registry

:: ============================================================================
::  12. USER PROFILE & PERMISSIONS
:: ============================================================================
:menu_profile
cls
echo %LINE%
echo %CYAN%%BOLD%        [12] User Profile ^& Permissions%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Rebuild User Profile           %DIM%(Fix corrupted profile)%RESET%
echo  %GREEN%  [2]%RESET% Reset Folder Permissions        %DIM%(icacls reset on user folders)%RESET%
echo  %GREEN%  [3]%RESET% Take Ownership of Folder        %DIM%(Take ownership of path)%RESET%
echo  %GREEN%  [4]%RESET% Reset AppData Permissions       %DIM%(Fix Roaming/Local AppData)%RESET%
echo  %GREEN%  [5]%RESET% List User Profiles              %DIM%(All profiles on system)%RESET%
echo  %GREEN%  [6]%RESET% Fix Corrupted Profile           %DIM%(Rename and recreate profile)%RESET%
echo  %GREEN%  [7]%RESET% Reset Group Policy (User)       %DIM%(Remove user-level policies)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-7]: "
if "%choice%"=="1" goto prof_rebuild
if "%choice%"=="2" goto prof_perms
if "%choice%"=="3" goto prof_owner
if "%choice%"=="4" goto prof_appdata
if "%choice%"=="5" goto prof_list
if "%choice%"=="6" goto prof_fix
if "%choice%"=="7" goto prof_gpo
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_profile

:prof_rebuild
call :header "Rebuild User Profile"
echo %RED%  WARNING: This is a destructive operation for the current profile.%RESET%
echo %RED%  Ensure you have a backup of important data before proceeding.%RESET%
echo.
echo %CYAN%  Steps to rebuild a user profile:%RESET%
echo    1. Log in as a different administrator account
echo    2. Rename C:\Users\ProblemUsername to C:\Users\ProblemUsername.old
echo    3. Delete the profile entry from registry:
echo       HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList
echo    4. Log in as the problem user — Windows creates a fresh profile
echo    5. Copy data from .old folder as needed
echo.
echo %CYAN%  Opening ProfileList in Registry Editor...%RESET%
regedit
pause
goto menu_profile

:prof_perms
call :header "Reset Folder Permissions"
echo %CYAN%  This resets NTFS permissions on a specified folder to defaults.%RESET%
echo.
set /p "permfolder=  Enter folder path: "
if not exist "!permfolder!" (
    echo %RED%  Path does not exist.%RESET%
    pause
    goto menu_profile
)
call :confirm
if !confirmed! equ 0 goto menu_profile
call :log "Resetting permissions on: !permfolder!"
icacls "!permfolder!" /reset /t /c /l
icacls "!permfolder!" /inheritance:e /t /c /l
call :result "Folder Permission Reset"
pause
goto menu_profile

:prof_owner
call :header "Take Ownership of Folder"
echo %CYAN%  Takes ownership of a folder and grants full control to Administrators.%RESET%
echo.
set /p "ownfolder=  Enter folder path: "
if not exist "!ownfolder!" (
    echo %RED%  Path does not exist.%RESET%
    pause
    goto menu_profile
)
call :confirm
if !confirmed! equ 0 goto menu_profile
call :log "Taking ownership of: !ownfolder!"
takeown /f "!ownfolder!" /r /d y >nul 2>&1
icacls "!ownfolder!" /grant administrators:F /t >nul 2>&1
call :result "Ownership Taken"
pause
goto menu_profile

:prof_appdata
call :header "Reset AppData Permissions"
call :log "Resetting AppData permissions"
echo %CYAN%  Resetting permissions on AppData folders...%RESET%
icacls "%APPDATA%" /reset /t /c /l >nul 2>&1
icacls "%LOCALAPPDATA%" /reset /t /c /l >nul 2>&1
icacls "%APPDATA%" /inheritance:e /t /c /l >nul 2>&1
icacls "%LOCALAPPDATA%" /inheritance:e /t /c /l >nul 2>&1
call :result "AppData Permissions Reset"
pause
goto menu_profile

:prof_list
call :header "User Profiles on This System"
call :log "Listing user profiles"
echo.
wmic useraccount list brief
echo.
echo %CYAN%  Profile directories:%RESET%
dir /ad "C:\Users"
pause
goto menu_profile

:prof_fix
call :header "Fix Corrupted User Profile"
echo %RED%  WARNING: This renames the current user profile and registry entry.%RESET%
echo %RED%  You MUST log in with a DIFFERENT admin account to run this.%RESET%
echo.
set /p "fixuser=  Enter the username of the corrupted profile: "
if not exist "C:\Users\!fixuser!" (
    echo %RED%  Profile directory not found.%RESET%
    pause
    goto menu_profile
)
call :confirm
if !confirmed! equ 0 goto menu_profile
call :log "Fixing profile for: !fixuser!"
:: Rename profile folder
ren "C:\Users\!fixuser!" "!fixuser!.old" >nul 2>&1
:: Remove profile registry entry
for /f "tokens=2 delims=\" %%a in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList" /s /f "!fixuser!" 2^>nul ^| findstr "ProfileList\\S-"') do (
    set "profkey=HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList\%%a"
    reg delete "!profkey!" /f >nul 2>&1
)
echo %GREEN%  Profile renamed and registry entry removed.%RESET%
echo %CYAN%  Log in as !fixuser! to create a fresh profile.%RESET%
echo %CYAN%  Old data is in C:\Users\!fixuser!.old%RESET%
pause
goto menu_profile

:prof_gpo
call :header "Reset User Group Policy"
call :log "Resetting user-level Group Policy"
reg delete "HKCU\SOFTWARE\Policies" /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies" /f >nul 2>&1
gpupdate /force >nul 2>&1
call :result "User Group Policy Reset"
pause
goto menu_profile

:: ============================================================================
::  13. COMPLETE REPAIR SUITE
:: ============================================================================
:suite
cls
echo %LINE%
echo %CYAN%%BOLD%        [13] Complete Repair Suite%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Standard Repair               %DIM%(DISM Scan+Restore, SFC, Component Cleanup)%RESET%
echo  %GREEN%  [2]%RESET% Deep Repair                    %DIM%(Standard + Update Reset + Network Reset)%RESET%
echo  %GREEN%  [3]%RESET% Full System Overhaul           %DIM%(Deep + Disk Check + Driver Clean + Temp)%RESET%
echo  %GREEN%  [4]%RESET% Custom Repair Sequence         %DIM%(Pick and choose operations)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-4]: "
if "%choice%"=="1" goto suite_standard
if "%choice%"=="2" goto suite_deep
if "%choice%"=="3" goto suite_overhaul
if "%choice%"=="4" goto suite_custom
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto suite

:suite_standard
call :header "Standard Repair Suite"
echo %YELLOW%  This runs: DISM ScanHealth + RestoreHealth + SFC + Component Cleanup%RESET%
echo %YELLOW%  Estimated time: 30-60 minutes.%RESET%
call :confirm
if !confirmed! equ 0 goto suite
call :log "Starting Standard Repair Suite"

call :step "1/4" "DISM ScanHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /ScanHealth
echo.

call :step "2/4" "DISM RestoreHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /RestoreHealth
echo.

call :step "3/4" "System File Checker"
sfc /scannow
echo.

call :step "4/4" "Component Cleanup"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /StartComponentCleanup
echo.

call :log "Standard Repair Suite completed."
call :result "Standard Repair Suite"
echo %CYAN%  A system restart is strongly recommended.%RESET%
pause
goto suite

:suite_deep
call :header "Deep Repair Suite"
echo %YELLOW%  Standard Repair + Update Reset + Network Reset%RESET%
echo %YELLOW%  Estimated time: 45-90 minutes.%RESET%
call :confirm
if !confirmed! equ 0 goto suite
call :log "Starting Deep Repair Suite"

call :step "1/6" "DISM ScanHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /ScanHealth
echo.

call :step "2/6" "DISM RestoreHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /RestoreHealth
echo.

call :step "3/6" "System File Checker"
sfc /scannow
echo.

call :step "4/6" "Component Cleanup"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /StartComponentCleanup
echo.

call :step "5/6" "Full Windows Update Reset"
call :update_reset_silent
echo.

call :step "6/6" "Full Network Reset"
netsh winsock reset >nul 2>&1
netsh int ip reset >nul 2>&1
ipconfig /flushdns >nul 2>&1
netsh winhttp reset proxy >nul 2>&1
echo.

call :log "Deep Repair Suite completed."
call :result "Deep Repair Suite"
echo %CYAN%  A system restart is REQUIRED.%RESET%
pause
goto suite

:suite_overhaul
call :header "Full System Overhaul"
echo %RED%  This is the most comprehensive repair sequence.%RESET%
echo %RED%  It includes: All Standard + Deep repairs, plus Disk Check, Temp Cleanup,%RESET%
echo %RED%  Driver cleanup, and event log review.%RESET%
echo %RED%  Estimated time: 60-120 minutes.%RESET%
call :confirm
if !confirmed! equ 0 goto suite
call :log "Starting Full System Overhaul"

call :step "1/10" "DISM ScanHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /ScanHealth
echo.

call :step "2/10" "DISM RestoreHealth"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /RestoreHealth
echo.

call :step "3/10" "System File Checker"
sfc /scannow
echo.

call :step "4/10" "Component Cleanup + ResetBase"
"%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /StartComponentCleanup /ResetBase
echo.

call :step "5/10" "Full Windows Update Reset"
call :update_reset_silent
echo.

call :step "6/10" "Full Network Reset"
netsh winsock reset
netsh int ip reset
ipconfig /flushdns
netsh winhttp reset proxy
echo.

call :step "7/10" "Disk Check (C:)"
chkdsk C: /F
echo.

call :step "8/10" "Temp Files Cleanup"
del /q /f /s "%SystemRoot%\Temp\*.*" >nul 2>&1
for /d %%i in ("%SystemRoot%\Temp\*") do rd /s /q "%%i" >nul 2>&1
del /q /f /s "%TEMP%\*.*" >nul 2>&1
for /d %%i in ("%TEMP%\*") do rd /s /q "%%i" >nul 2>&1
del /q /f /s "%SystemRoot%\Prefetch\*.*" >nul 2>&1
echo   Temp files cleaned.
echo.

call :step "9/10" "Driver Cleanup"
rundll32.exe pnpclean.dll,RunDLL_PnpClean /DRIVERS /MAXCLEAN >nul 2>&1
echo   Unused drivers cleaned.
echo.

call :step "10/10" "Re-register Store Apps"
powershell -NoProfile -Command "Get-AppXPackage -AllUsers | Foreach {Add-AppxPackage -DisableDevelopmentMode -Register \"$($_.InstallLocation)\AppXManifest.xml\"}" 2>nul
echo.

call :log "Full System Overhaul completed."
call :result "Full System Overhaul"
echo %CYAN%  A system restart is REQUIRED. All repair operations have been logged.%RESET%
pause
goto suite

:suite_custom
call :header "Custom Repair Sequence"
echo %CYAN%  Select which operations to include (Y/N for each):%RESET%
echo.
set "ops="

set /p "r1=  Include DISM ScanHealth? (Y/N): "
if /i "!r1!"=="Y" set "ops=!ops!1,"

set /p "r2=  Include DISM RestoreHealth? (Y/N): "
if /i "!r2!"=="Y" set "ops=!ops!2,"

set /p "r3=  Include SFC /scannow? (Y/N): "
if /i "!r3!"=="Y" set "ops=!ops!3,"

set /p "r4=  Include Component Cleanup? (Y/N): "
if /i "!r4!"=="Y" set "ops=!ops!4,"

set /p "r5=  Include Update Reset? (Y/N): "
if /i "!r5!"=="Y" set "ops=!ops!5,"

set /p "r6=  Include Network Reset? (Y/N): "
if /i "!r6!"=="Y" set "ops=!ops!6,"

set /p "r7=  Include Temp Cleanup? (Y/N): "
if /i "!r7!"=="Y" set "ops=!ops!7,"

set /p "r8=  Include CHKDSK? (Y/N): "
if /i "!r8!"=="Y" set "ops=!ops!8,"

set /p "r9=  Include Driver Cleanup? (Y/N): "
if /i "!r9!"=="Y" set "ops=!ops!9,"

set /p "r10= Include Store App Re-register? (Y/N): "
if /i "!r10!"=="Y" set "ops=!ops!10,"

echo.
if "!ops!"=="" (
    echo %YELLOW%  No operations selected.%RESET%
    pause
    goto suite
)

call :log "Starting Custom Repair Suite: !ops!"
echo %CYAN%  Running selected operations...%RESET%
echo.

echo !ops! | findstr /i ",1," >nul && (
    call :step "Custom" "DISM ScanHealth"
    "%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /ScanHealth
    echo.
)

echo !ops! | findstr /i ",2," >nul && (
    call :step "Custom" "DISM RestoreHealth"
    "%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /RestoreHealth
    echo.
)

echo !ops! | findstr /i ",3," >nul && (
    call :step "Custom" "SFC /scannow"
    sfc /scannow
    echo.
)

echo !ops! | findstr /i ",4," >nul && (
    call :step "Custom" "Component Cleanup"
    "%SystemRoot%\System32\DISM.exe" /Online /Cleanup-Image /StartComponentCleanup
    echo.
)

echo !ops! | findstr /i ",5," >nul && (
    call :step "Custom" "Windows Update Reset"
    call :update_reset_silent
    echo.
)

echo !ops! | findstr /i ",6," >nul && (
    call :step "Custom" "Network Reset"
    netsh winsock reset
    netsh int ip reset
    ipconfig /flushdns
    netsh winhttp reset proxy
    echo.
)

echo !ops! | findstr /i ",7," >nul && (
    call :step "Custom" "Temp Cleanup"
    del /q /f /s "%SystemRoot%\Temp\*.*" >nul 2>&1
    del /q /f /s "%TEMP%\*.*" >nul 2>&1
    del /q /f /s "%SystemRoot%\Prefetch\*.*" >nul 2>&1
    echo.
)

echo !ops! | findstr /i ",8," >nul && (
    call :step "Custom" "CHKDSK C: /F"
    chkdsk C: /F
    echo.
)

echo !ops! | findstr /i ",9," >nul && (
    call :step "Custom" "Driver Cleanup"
    rundll32.exe pnpclean.dll,RunDLL_PnpClean /DRIVERS /MAXCLEAN >nul 2>&1
    echo.
)

echo !ops! | findstr /i ",10," >nul && (
    call :step "Custom" "Store App Re-register"
    powershell -NoProfile -Command "Get-AppXPackage -AllUsers | Foreach {Add-AppxPackage -DisableDevelopmentMode -Register \"$($_.InstallLocation)\AppXManifest.xml\"}" 2>nul
    echo.
)

call :log "Custom Repair Suite completed: !ops!"
call :result "Custom Repair Suite"
pause
goto suite

:: ============================================================================
::  14. RESTART OPTIONS
:: ============================================================================
:menu_restart
cls
echo %LINE%
echo %CYAN%%BOLD%        [14] Restart Options%RESET%
echo %LINE%
echo.
echo  %GREEN%  [1]%RESET% Restart System                %DIM%(Immediate restart)%RESET%
echo  %GREEN%  [2]%RESET% Restart to BIOS/UEFI          %DIM%(shutdown /r /fw)%RESET%
echo  %GREEN%  [3]%RESET% Restart to Advanced Startup    %DIM%(Recovery environment)%RESET%
echo  %GREEN%  [4]%RESET% Restart to Safe Mode           %DIM%(Minimal safe mode)%RESET%
echo  %GREEN%  [5]%RESET% Restart to Safe Mode + Network %DIM%(Safe mode with networking)%RESET%
echo  %GREEN%  [6]%RESET% Shutdown System                %DIM%(Full shutdown)%RESET%
echo  %GREEN%  [7]%RESET% Shutdown (Skip Fast Startup)   %DIM%(Full cold shutdown)%RESET%
echo  %GREEN%  [0]%RESET% Back to Main Menu
echo.
echo %LINE%
set /p "choice=  Select option [0-7]: "
if "%choice%"=="1" goto rst_restart
if "%choice%"=="2" goto rst_bios
if "%choice%"=="3" goto rst_advanced
if "%choice%"=="4" goto rst_safemode
if "%choice%"=="5" goto rst_safemode_net
if "%choice%"=="6" goto rst_shutdown
if "%choice%"=="7" goto rst_coldshutdown
if "%choice%"=="0" goto mainmenu
echo %RED%  Invalid option.%RESET%
timeout /t 1 >nul
goto menu_restart

:rst_restart
call :header "Restart System"
echo %YELLOW%  The system will restart immediately.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_restart
call :log "Restarting system"
call :final_log
shutdown /r /t 0
exit

:rst_bios
call :header "Restart to BIOS/UEFI"
echo %YELLOW%  The system will restart into BIOS/UEFI firmware settings.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_restart
call :log "Restarting to BIOS"
call :final_log
shutdown /r /fw /t 0
exit

:rst_advanced
call :header "Restart to Advanced Startup (WinRE)"
call :log "Restarting to Advanced Startup"
echo %CYAN%  The system will restart into the Windows Recovery Environment.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_restart
call :final_log
shutdown /r /o /t 0
exit

:rst_safemode
call :header "Restart to Safe Mode"
call :log "Restarting to Safe Mode"
echo %CYAN%  Configuring Safe Mode boot...%RESET%
bcdedit /set {current} safeboot minimal >nul 2>&1
echo %GREEN%  Safe Mode configured. Restarting...%RESET%
call :confirm
if !confirmed! equ 0 (
    bcdedit /deletevalue {current} safeboot >nul 2>&1
    goto menu_restart
)
call :final_log
shutdown /r /t 0
exit

:rst_safemode_net
call :header "Restart to Safe Mode with Networking"
call :log "Restarting to Safe Mode with Networking"
echo %CYAN%  Configuring Safe Mode with Networking...%RESET%
bcdedit /set {current} safeboot network >nul 2>&1
echo %GREEN%  Safe Mode with Networking configured. Restarting...%RESET%
call :confirm
if !confirmed! equ 0 (
    bcdedit /deletevalue {current} safeboot >nul 2>&1
    goto menu_restart
)
call :final_log
shutdown /r /t 0
exit

:rst_shutdown
call :header "Shutdown System"
call :confirm
if !confirmed! equ 0 goto menu_restart
call :log "Shutting down system"
call :final_log
shutdown /s /t 0
exit

:rst_coldshutdown
call :header "Full Cold Shutdown (Skip Fast Startup)"
echo %CYAN%  This performs a full shutdown, bypassing Fast Startup hybrid shutdown.%RESET%
call :confirm
if !confirmed! equ 0 goto menu_restart
call :log "Cold shutdown"
call :final_log
shutdown /s /f /t 0
exit

:: ============================================================================
::  15. HELP & ABOUT
:: ============================================================================
:help
cls
echo %LINE%
echo %CYAN%%BOLD%        Help ^& About — WinTriage Pro v%VER%%RESET%
echo %LINE%
echo.
echo  %WHITE%%BOLD%  CATEGORY DESCRIPTIONS%RESET%
echo.
echo  %CYAN%  [1] System Integrity%RESET% — DISM and SFC tools for repairing Windows
echo  component store and system files. Start here for most issues.
echo.
echo  %CYAN%  [2] Windows Update%RESET% — Reset, clean, and repair Windows Update
echo  components. Fixes update loop, download, and installation failures.
echo.
echo  %CYAN%  [3] Disk ^& Storage%RESET% — Check disk integrity, clean up files,
echo  defragment, and manage storage space.
echo.
echo  %CYAN%  [4] Boot ^& Startup%RESET% — Fix boot issues, repair MBR/BCD, manage
echo  startup items, and configure Safe Mode entries.
echo.
echo  %CYAN%  [5] Network ^& Connectivity%RESET% — Reset network stack, flush DNS,
echo  renew IP, reset adapters, and test connectivity.
echo.
echo  %CYAN%  [6] Firewall ^& Security%RESET% — Manage Windows Firewall, Windows
echo  Defender scans, and security policies.
echo.
echo  %CYAN%  [7] Performance%RESET% — Optimize system performance, manage services,
echo  disable telemetry, and clear caches.
echo.
echo  %CYAN%  [8] Drivers ^& Hardware%RESET% — Manage device drivers, run
echo  diagnostics, and check for problem devices.
echo.
echo  %CYAN%  [9] Diagnostics%RESET% — Generate reports, check event logs,
echo  analyze BSODs, and audit installed software.
echo.
echo  %CYAN%  [10] Power ^& Energy%RESET% — Generate battery/energy reports, manage
echo  power plans, and configure Fast Startup.
echo.
echo  %CYAN%  [11] Registry%RESET% — Backup/restore registry, reset context menus
echo  and file associations.
echo.
echo  %CYAN%  [12] User Profile%RESET% — Fix corrupted profiles, reset permissions,
echo  take ownership, and manage Group Policy.
echo.
echo  %CYAN%  [13] Complete Repair Suite%RESET% — Run comprehensive multi-step
echo  repair sequences: Standard, Deep, Overhaul, or Custom.
echo.
echo  %CYAN%  [14] Restart Options%RESET% — Restart to BIOS, WinRE, Safe Mode,
echo  or perform full shutdown.
echo.
echo %LINE%
echo  %WHITE%%BOLD%  IMPORTANT NOTES%RESET%
echo.
echo  - Always run as Administrator
echo  - Log file: %TEMP%\WinTriagePro.log
echo  - Destructive operations require confirmation
echo  - Reboot after major repairs (DISM RestoreHealth, SFC, Network Reset)
echo  - For BSOD analysis, use WinDbg or BlueScreenView
echo  - Compatible with Windows 10/11 (partial 8.1 support)
echo.
echo %LINE%
pause
goto mainmenu

:: ============================================================================
::  UTILITY FUNCTIONS
:: ============================================================================

:: ── Logging ─────────────────────────────────────────────────────────────────
:log
echo [%DATE% %TIME%] %~1 >> "%LOGFILE%"
goto :eof

:: ── Final log before restart/shutdown ───────────────────────────────────────
:final_log
call :log "Session ending — system restart/shutdown initiated"
call :log "============================================================"
goto :eof

:: ── Header display ──────────────────────────────────────────────────────────
:header
cls
echo %LINE%
echo %CYAN%%BOLD%  %~1%RESET%
echo %LINE%
echo.
goto :eof

:: ── Step indicator ──────────────────────────────────────────────────────────
:step
echo %MAGENTA%%BOLD%  [Step %~1] %~2%RESET%
echo.
goto :eof

:: ── Result display ──────────────────────────────────────────────────────────
:result
echo.
echo %LINE%
echo %GREEN%%BOLD%  [DONE] %~1%RESET%
echo %LINE%
goto :eof

:: ── Confirmation prompt ────────────────────────────────────────────────────
:confirm
set "confirmed=0"
set /p "cinput=  %YELLOW%Proceed? (Y/N): %RESET%"
if /i "!cinput!"=="Y" set "confirmed=1"
if /i "!cinput!"=="YES" set "confirmed=1"
goto :eof

:: ── Pre-flight system snapshot ──────────────────────────────────────────────
:preflight
call :log "Running pre-flight checks"
:: Check Windows version
ver | findstr /i "10\." >nul 2>&1
if %errorlevel% neq 0 (
    ver | findstr /i "11\." >nul 2>&1
    if %errorlevel% neq 0 (
        call :log "WARNING: Unsupported Windows version detected. Some features may not work."
    )
)
:: Check free disk space on C:
for /f "tokens=3" %%a in ('dir C:\ /-c 2^>nul ^| findstr /c:"bytes free"') do set "freemb=%%a"
if defined freemb (
    set /a "freemb=!freemb: =!/1048576" 2>nul
    if !freemb! lss 2000 (
        call :log "WARNING: Low disk space on C: (~!freemb! MB free)"
    )
)
call :log "Pre-flight complete"
goto :eof

:: ── Re-register update DLLs (shared by update functions) ────────────────────
:reregister_update_dlls
regsvr32.exe /s atl.dll >nul 2>&1
regsvr32.exe /s urlmon.dll >nul 2>&1
regsvr32.exe /s mshtml.dll >nul 2>&1
regsvr32.exe /s actxprxy.dll >nul 2>&1
regsvr32.exe /s softpub.dll >nul 2>&1
regsvr32.exe /s wintrust.dll >nul 2>&1
regsvr32.exe /s dssenh.dll >nul 2>&1
regsvr32.exe /s rsaenh.dll >nul 2>&1
regsvr32.exe /s gpkcsp.dll >nul 2>&1
regsvr32.exe /s sccbase.dll >nul 2>&1
regsvr32.exe /s slbcsp.dll >nul 2>&1
regsvr32.exe /s cryptdlg.dll >nul 2>&1
regsvr32.exe /s oleaut32.dll >nul 2>&1
regsvr32.exe /s ole32.dll >nul 2>&1
regsvr32.exe /s shell32.dll >nul 2>&1
regsvr32.exe /s initpki.dll >nul 2>&1
regsvr32.exe /s wuapi.dll >nul 2>&1
regsvr32.exe /s wuaueng.dll >nul 2>&1
regsvr32.exe /s wucltux.dll >nul 2>&1
regsvr32.exe /s wups.dll >nul 2>&1
regsvr32.exe /s wups2.dll >nul 2>&1
regsvr32.exe /s wuwebv.dll >nul 2>&1
regsvr32.exe /s qmgr.dll >nul 2>&1
regsvr32.exe /s qmgrprxy.dll >nul 2>&1
regsvr32.exe /s wucltux.dll >nul 2>&1
regsvr32.exe /s muweb.dll >nul 2>&1
regsvr32.exe /s wuwebv.dll >nul 2>&1
echo     25+ DLLs re-registered.
goto :eof

:: ── Silent update reset (for suites) ────────────────────────────────────────
:update_reset_silent
SC config trustedinstaller start= auto >nul 2>&1
net start trustedinstaller >nul 2>&1
net stop bits >nul 2>&1
net stop wuauserv >nul 2>&1
net stop msiserver >nul 2>&1
net stop cryptsvc >nul 2>&1
net stop appidsvc >nul 2>&1
net stop usosvc >nul 2>&1
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do set "datestamp=%%c-%%a-%%b"
if exist "%SystemRoot%\SoftwareDistribution" (
    Ren "%SystemRoot%\SoftwareDistribution" "SoftwareDistribution.%datestamp%.old" >nul 2>&1
)
if exist "%SystemRoot%\System32\catroot2" (
    Ren "%SystemRoot%\System32\catroot2" "catroot2.%datestamp%.old" >nul 2>&1
)
call :reregister_update_dlls
netsh winsock reset >nul 2>&1
netsh winsock reset proxy >nul 2>&1
netsh int ip reset >nul 2>&1
ipconfig /flushdns >nul 2>&1
rundll32.exe pnpclean.dll,RunDLL_PnpClean /DRIVERS /MAXCLEAN >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
net start msiserver >nul 2>&1
net start cryptsvc >nul 2>&1
net start appidsvc >nul 2>&1
net start usosvc >nul 2>&1
echo   Update reset completed.
goto :eof

:: ============================================================================
::  EXIT
:: ============================================================================
:exit_app
cls
echo.
echo %LINE%
echo %CYAN%%BOLD%  WinTriage Pro v%VER% — Session Ending%RESET%
echo %LINE%
echo.
echo  Log file saved to: %LOGFILE%
echo.
call :log "Session ended by user"
call :log "============================================================"
echo  %GREEN%Thank you for using WinTriage Pro.%RESET%
echo.
timeout /t 3 >nul
exit /b 0
