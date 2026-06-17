# WinTriage Pro v2.0

**Professional Windows Troubleshooting Toolkit** — A comprehensive, menu-driven batch script for diagnosing, repairing, and optimizing Windows 10/11 systems.

---

## Origin & Fork History

This project is a heavily enhanced fork of the original **Windows Repair Tool** by [Mohabdo21](https://github.com/Mohabdo21):

🔗 **Original Repository:** [here](https://github.com/Mohabdo21/Windows-Repair-Tool)

It has been completely rewritten, expanded, and is now actively maintained by the **Zero One Community**:

🔗 **Current Repository:** [here](https://github.com/zero-one-community/Windows-Repair-Tool2)
## Analysis and comparison with new updated version

| | Original | WinTriage Pro v2.0 |
|---|---|---|
| Menu options | 10 | **90+** across 15 categories |
| Logging | None | Timestamped session log |
| Color output | None | ANSI color-coded |
| Confirmation prompts | None | Destructive ops require Y/N |
| Sub-menus | Flat list | Hierarchical with navigation |
| Repair suites | One (sequential) | 4 tiers + custom builder |
| Network tools | None | 12 operations |
| Diagnostics | None | 9 reporting tools |
| Driver management | None | 8 operations |
| Power/energy | None | 8 operations |
| Registry tools | None | 7 operations |
| User profile tools | None | 7 operations |

---

## Quick Start

### Option 1: Direct Download

1. Download **`WinTriagePro.bat`** from the [releases page](https://github.com/zero-one-community/Windows-Repair-Tool2/releases)
2. Right-click the file → **Run as Administrator**
3. That's it — the menu appears instantly

### Option 2: Clone with Git

```cmd
git clone https://github.com/zero-one-community/Windows-Repair-Tool2.git
cd Windows-Repair-Tool2
WinTriagePro.bat
```

### Option 3: Install via Winget

If you have [winget](https://learn.microsoft.com/en-us/windows/package-manager/winget/) (pre-installed on Windows 10 1709+ and Windows 11):

```powershell
# Install WinTriage Pro
winget install --id ZeroOneCommunity.WinTriagePro --source winget
```

> **Note:** If the package is not yet published to the winget repository, you can install it manually by adding the manifest. See [Contributing a package to winget](https://learn.microsoft.com/en-us/windows/package-manager/package/) for details. Alternatively, use the direct download method above.

#### Installing Winget (if not already available)

Winget comes pre-installed on modern Windows. If it's missing:

```powershell
# Check if winget is available
winget --version

# If not found, install via Microsoft Store:
# Open Microsoft Store → Search "App Installer" → Install/Update

# Or install via PowerShell (requires admin):
# Download the latest .appxbundle from:
# https://github.com/microsoft/winget-cli/releases
Add-AppxPackage -Path ".\Microsoft.DesktopAppInstaller_8wekyb3d8bbwe.appxbundle"
```

#### Useful Winget Commands for Troubleshooting

WinTriage Pro pairs well with winget for software-level repairs:

```powershell
# List all installed applications
winget list

# Upgrade all outdated applications
winget upgrade --all

# Repair a specific installed app
winget repair --id <PackageID>

# Install Sysinternals suite (advanced diagnostics)
winget install --id Microsoft.SysinternalsSuite --source winget

# Install BlueScreenView (BSOD analysis)
winget install --id NirSoft.BlueScreenView --source winget

# Install WinDbg Preview (crash dump analysis)
winget install --id Microsoft.WinDbg.Preview --source winget

# Install HWiNFO (hardware monitoring)
winget install --id REALiX.HWiNFO --source winget
```

---

## Requirements

| Requirement | Details |
|---|---|
| **OS** | Windows 10 (build 1903+), Windows 11 (full support), Windows 8.1 (partial) |
| **Privileges** | Administrator (script auto-detects and refuses if not elevated) |
| **Architecture** | x64 recommended, x86 supported |
| **Internet** | Required for DISM /RestoreHealth, Defender updates, and MSRT download |
| **Terminal** | Windows Terminal or ConHost (ANSI colors require Windows 10+) |

---

## Feature Categories

### 1. System Integrity & Repair
Core DISM and SFC operations for repairing the Windows component store and protected system files.

| Option | Command | Description |
|---|---|---|
| Quick Health Check | `DISM /Online /Cleanup-Image /CheckHealth` | Fast corruption flag check |
| Detailed Scan | `DISM /Online /Cleanup-Image /ScanHealth` | Full image corruption scan |
| Repair System Image | `DISM /Online /Cleanup-Image /RestoreHealth` | Download and repair from Windows Update |
| System File Checker | `SFC /scannow` | Scan and repair protected system files |
| Component Cleanup | `DISM /StartComponentCleanup` | Remove superseded components |
| Component Cleanup Reset | `DISM /StartComponentCleanup /ResetBase` | Aggressive cleanup — **prevents uninstalling updates** |
| SFC Offline Scan | `SFC /scanboot` | Schedule boot-time scan |
| Full Integrity Suite | Sequential | ScanHealth → RestoreHealth → SFC |

### 2. Windows Update Troubleshooting
Comprehensive update stack reset and repair for fixing update loops, download failures, and installation errors.

| Option | Description |
|---|---|
| Full Update Reset | Stop services → rename folders → re-register 25+ DLLs → reset network → restart services |
| Clear Update Cache | Delete downloaded update files from SoftwareDistribution |
| Re-register Update DLLs | Re-register all Windows Update related DLLs |
| Reset Update Policies | Remove Group Policy overrides blocking updates |
| Reset Windows Store Cache | Run WSReset.exe |
| Restart Update Services | Start BITS, wuauserv, USO, and related services |
| Check Update Status | Display recent update history and service status |
| Install Pending Updates | Trigger UsoClient scan/download/install |

### 3. Disk & Storage
Disk integrity verification, cleanup, and optimization tools.

| Option | Description |
|---|---|
| Check Disk (read-only) | `CHKDSK C:` — scan without repair |
| Check Disk with Repair | `CHKDSK C: /F` — fixes filesystem errors (may schedule reboot) |
| Check Disk Full | `CHKDSK C: /F /R` — thorough bad-sector scan (slow) |
| Disk Cleanup | Launch `cleanmgr.exe` |
| Disk Cleanup Automated | Auto-clean temp files, update cleanup, error reports |
| Defragment Drive | `defrag C: /O` — optimize (HDD only) |
| TRIM Optimization | `defrag C: /L` — SSD TRIM |
| Disk Space Report | Volume summary + largest folders |
| Temp Files Cleanup | Windows Temp, User Temp, Prefetch, Recent files |
| Cleanup Old Windows Updates | DISM component cleanup with ResetBase |

### 4. Boot & Startup
Master Boot Record, Boot Configuration Data, and startup management.

| Option | Description |
|---|---|
| Fix MBR | `bootrec /fixmbr` |
| Fix Boot Sector | `bootrec /fixboot` |
| Rebuild BCD | `bootrec /rebuildbcd` |
| Full Boot Repair | All three above + BCD export |
| Scan for OS Entries | `bootrec /scanos` |
| View Boot Configuration | `bcdedit /enum` |
| Reset Boot Configuration | Full BCD backup, delete, and rebuild from scratch |
| Enable Safe Mode Boot | Add Safe Mode entries to boot menu |
| Startup Items Report | Registry Run keys + Task Manager + Scheduled Tasks |
| Clean Boot Config | Disable non-Microsoft services and startup items |

### 5. Network & Connectivity
Complete network stack reset, adapter management, and connectivity testing.

| Option | Description |
|---|---|
| Full Network Reset | Winsock + TCP/IP + DNS + Proxy (comprehensive) |
| Reset Winsock | `netsh winsock reset` |
| Reset TCP/IP Stack | `netsh int ip reset` |
| Flush DNS | `ipconfig /flushdns` |
| Release and Renew IP | `ipconfig /release` + `/renew` |
| Reset Proxy | `netsh winhttp reset proxy` + clear IE proxy registry |
| Reset Network Adapters | Disable/re-enable all active adapters via PowerShell |
| Clear ARP Cache | `netsh interface ip delete arpcache` |
| Reset Routing Table | `route -f` |
| Network Diagnostics | Full dump: ipconfig, routing, DNS, netstat |
| Test Connectivity | Gateway ping → Internet IP ping → DNS resolution test |
| Reset Hosts File | Restore default Windows hosts file |

### 6. Firewall & Security
Windows Firewall, Defender, and security policy management.

| Option | Description |
|---|---|
| Reset Firewall | `netsh advfirewall reset` — remove all custom rules |
| Firewall Status | Show profile states and active rules |
| Quick Defender Scan | `Start-MpScan -ScanType QuickScan` |
| Full Defender Scan | `Start-MpScan -ScanType FullScan` (1-2 hours) |
| Update Defender Signatures | `Update-MpSignature` |
| Defender Status Report | Signature version, last scan time, protection state |
| Offline Defender Scan | `Start-MpWDOScan` — reboot into offline scan |
| Reset Security Policies | `secedit /configure` with default template |
| MSRT Scan | Download and run Microsoft Malicious Software Removal Tool |

### 7. Performance & Optimization
System tuning, service management, and telemetry control.

| Option | Description |
|---|---|
| Power Plan Reset | `powercfg -restoredefaultschemes` |
| High Performance Plan | Switch to the High Performance power plan |
| Disable/Enable SysMain | Toggle Superfetch/SysMain service |
| Disable/Enable Search Indexer | Toggle Windows Search service |
| Disable Telemetry | Stop and disable DiagTrack + dmwappushservice |
| Clear Icon/Thumbnail Cache | Kill explorer, delete caches, restart |
| Disable Game Bar/DVR | Registry disable of GameDVR |
| Performance Report | CPU, memory, top processes, disk activity |

### 8. Drivers & Hardware
Device driver management and hardware diagnostics.

| Option | Description |
|---|---|
| Driver Verifier | Launch `verifier.exe` — detect faulty drivers |
| Problem Devices | List devices with ConfigManager errors |
| All Installed Drivers | `driverquery /v` |
| Cleanup Old Drivers | List and guide removal of unused driver packages |
| Export Driver List | Save driver list to Desktop as `.txt` |
| Third-Party Drivers | List non-Microsoft drivers (conflict sources) |
| Memory Diagnostic | `mdsched.exe` — schedule boot-time RAM test |
| Hardware Report | CPU, RAM, disk, full systeminfo |

### 9. Diagnostics & Reports
Event log analysis, BSOD investigation, and full system auditing.

| Option | Description |
|---|---|
| Full System Info | `systeminfo` dump |
| System Event Errors | Last 50 System log errors |
| Application Event Errors | Last 50 Application log errors |
| BSOD Analysis | List minidumps + last BugCheck events |
| Reliability Monitor | `perfmon /rel` |
| Full Diagnostic Export | Complete report saved to Desktop as `.txt` |
| Clear Event Logs | Delete all Windows event logs (forensic — use with caution) |
| System Uptime | Time since last boot |
| Installed Software Audit | All installed programs with version and publisher |

### 10. Power & Energy
Battery health, energy efficiency, and power configuration.

| Option | Description |
|---|---|
| Battery Report | `powercfg /batteryreport` → HTML on Desktop |
| Energy Report | `powercfg /energy` → HTML on Desktop |
| Sleep Study | `powercfg /sleepstudy` → HTML on Desktop |
| Power Plan Details | `powercfg /query` |
| Available Sleep States | `powercfg /availablesleepstates` |
| Wake Source Report | `powercfg /lastwake` + wake-armed devices |
| Disable Fast Startup | Set HiberbootEnabled = 0 |
| Enable Fast Startup | Set HiberbootEnabled = 1 |

### 11. Registry Tools
Registry backup, restoration, and selective resets.

| Option | Description |
|---|---|
| Backup Registry | Export full registry to `.reg` file on Desktop |
| Scan Registry | Guidance + auto-download Sysinternals Autoruns |
| Restore from Backup | Import a `.reg` file |
| Reset Windows Store Keys | Re-register Store app packages |
| Reset Context Menu | Remove third-party context menu handlers, restore defaults |
| Reset File Associations | Delete user file association choices |
| Compact Registry | Schedule registry compaction on next boot |

### 12. User Profile & Permissions
Profile repair, NTFS permissions, and Group Policy management.

| Option | Description |
|---|---|
| Rebuild User Profile | Step-by-step guide + open ProfileList in regedit |
| Reset Folder Permissions | `icacls /reset /t` on specified path |
| Take Ownership | `takeown` + grant Administrators full control |
| Reset AppData Permissions | Fix Roaming and Local AppData ACLs |
| List User Profiles | `wmic useraccount` + C:\Users directory |
| Fix Corrupted Profile | Rename profile folder, remove registry entry for fresh creation |
| Reset User Group Policy | Delete HKCU Policies + gpupdate /force |

### 13. Complete Repair Suite
Multi-step automated repair sequences for different severity levels.

| Suite | Steps | Description |
|---|---|---|
| **Standard** | 4 | ScanHealth → RestoreHealth → SFC → Component Cleanup |
| **Deep** | 6 | Standard + Update Reset + Network Reset |
| **Full Overhaul** | 10 | Deep + CHKDSK + Temp Cleanup + Driver Cleanup + Store Re-register |
| **Custom** | Pick any | Choose from 10 operations à la carte |

### 14. Restart Options
System restart and shutdown variants.

| Option | Description |
|---|---|
| Restart System | `shutdown /r /t 0` |
| Restart to BIOS/UEFI | `shutdown /r /fw /t 0` |
| Restart to WinRE | `shutdown /r /o /t 0` — Windows Recovery Environment |
| Restart to Safe Mode | Set BCD safeboot minimal, then restart |
| Restart to Safe Mode + Network | Set BCD safeboot network, then restart |
| Shutdown | `shutdown /s /t 0` |
| Cold Shutdown | `shutdown /s /f /t 0` — bypass Fast Startup |

---

## Logging

All operations are logged with timestamps to:

```
%TEMP%\WinTriagePro.log
```

Example log entries:
```
[2026-06-17 14:32:01.45] ============================================================
[2026-06-17 14:32:01.45] WinTriage Pro v2.0 — Session Started
[2026-06-17 14:32:01.45] Date: 2026-06-17  Time: 14:32:01.45
[2026-06-17 14:32:01.45] Computer: DESKTOP-ABC  User: Admin
[2026-06-17 14:32:01.45] ============================================================
[2026-06-17 14:32:05.12] Running: DISM /Online /Cleanup-Image /ScanHealth
[2026-06-17 14:35:22.89] Completed: DISM /ScanHealth — ErrorLevel: 0
```

---

## Safety Features

- **Admin check** — script refuses to run without elevation
- **Confirmation prompts** — every destructive operation requires explicit Y/N
- **Red warnings** — high-risk operations are clearly marked with `WARNING` banners
- **Pre-flight checks** — OS version validation and low disk space warnings
- **BCD backup** — boot configuration is backed up before any BCD modification
- **Registry backup** — export before any registry modification
- **Folder rename, not delete** — SoftwareDistribution and catroot2 are renamed with date stamps, not deleted

---

## Recommended Companion Tools

Install these via winget for a complete troubleshooting toolkit:

```powershell
# Sysinternals Suite — Process Monitor, Autoruns, etc.
winget install --id Microsoft.SysinternalsSuite --source winget

# BlueScreenView — BSOD crash dump viewer
winget install --id NirSoft.BlueScreenView --source winget

# WinDbg Preview — Advanced crash dump analysis
winget install --id Microsoft.WinDbg.Preview --source winget

# HWiNFO — Hardware monitoring and sensor data
winget install --id REALiX.HWiNFO --source winget

# CrystalDiskInfo — Disk health (S.M.A.R.T.) monitoring
winget install --id CrystalDewWorld.CrystalDiskInfo --source winget

# CrystalDiskMark — Disk benchmarking
winget install --id CrystalDewWorld.CrystalDiskMark --source winget

# CPU-Z — CPU, motherboard, and RAM information
winget install --id CPUID.CPU-Z --source winget

# GPU-Z — GPU information and monitoring
winget install --id TechPowerUp.GPU-Z --source winget

# Wireshark — Network packet analysis
winget install --id WiresharkFoundation.Wireshark --source winget
```

---

## Common Workflows

### "Windows Update is stuck / failing"
1. Run **Category 2 → Option 1** (Full Update Reset)
2. Restart the computer
3. Run **Category 2 → Option 8** (Install Pending Updates)
4. Check **Category 2 → Option 7** (Update Status)

### "System is unstable / random crashes"
1. Run **Category 9 → Option 4** (BSOD Analysis) to identify the crash
2. Run **Category 13 → Option 1** (Standard Repair Suite)
3. Run **Category 8 → Option 7** (Memory Diagnostic)
4. Run **Category 8 → Option 1** (Driver Verifier) if crashes persist

### "Slow performance"
1. Run **Category 9 → Option 10** (Performance Report) to identify bottlenecks
2. Run **Category 7 → Option 2** (High Performance Plan)
3. Run **Category 7 → Option 3** (Disable SysMain) if low RAM
4. Run **Category 7 → Option 7** (Disable Telemetry)
5. Run **Category 3 → Option 9** (Temp Files Cleanup)
6. Run **Category 3 → Option 6 or 7** (Defrag or TRIM)

### "No internet / network issues"
1. Run **Category 5 → Option 11** (Test Connectivity) to diagnose
2. Run **Category 5 → Option 1** (Full Network Reset)
3. Restart the computer
4. If still failing, try **Category 5 → Option 7** (Reset Network Adapters)

### "Won't boot properly"
1. Boot from Windows installation media
2. Open Command Prompt from Recovery Environment
3. Run **Category 4 → Option 4** (Full Boot Repair)
4. If BCD is completely corrupted, use **Category 4 → Option 7** (Reset BCD)

---

## File Structure

```
Windows-Repair-Tool2/
├── WinTriagePro.bat          # Main script — the complete toolkit
├── README.md                 # This documentation
└── LICENSE                   # MIT License
```

---

## Contributing

Contributions are welcome! To contribute:

1. Fork the repository at [zero-one-community/Windows-Repair-Tool2](https://github.com/zero-one-community/Windows-Repair-Tool2)
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push to the branch: `git push origin feature/your-feature`
5. Open a Pull Request

### Contribution Ideas
- PowerShell module version of WinTriage Pro
- GUI wrapper (WinForms / WPF)
- Additional troubleshooting categories
- Localization (multi-language support)
- Automated testing via Windows Sandbox

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

The original work by [Mohabdo21](https://github.com/Mohabdo21) is also MIT licensed.

---

## Acknowledgments

- **Mohabdo21** — Creator of the [original Windows Repair Tool](https://github.com/Mohabdo21/Windows-Repair-Tool)
- **[Zero One Community](https://github.com/zero-one-community)** — Complete rewrite, expansion, and ongoing maintenance
- **[Hunter zen RU](https://github.com/hunter-zen-RU)** - our moderator and the founder of zero one community specialist x in absential
- **Microsoft** — DISM, SFC, and the built-in troubleshooting tools that make this script possible
- **Sysinternals** — For Autoruns, Process Monitor, and the entire suite of advanced utilities

---

<p align="center">
  <strong><h1>WinTriage Pro v2.0</h1></strong><br>
  Built with ⚙️ by the <a href="https://github.com/zero-one-community">Zero One Community</a><br>
  Forked from <a href="https://github.com/Mohabdo21/Windows-Repair-Tool">Mohabdo21/Windows-Repair-Tool</a>
</p>
