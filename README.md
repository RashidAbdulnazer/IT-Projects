# IT Infrastructure Monitoring & Administration Toolkit

A practical PowerShell toolkit for day-to-day Windows system administration and IT support.

## Included scripts

| Script | Purpose |
|---|---|
| `Test-NetworkConnectivity.ps1` | Checks DNS resolution and connectivity to common network targets. |
| `Get-SystemHealth.ps1` | Reports Windows version, uptime, memory, disk capacity, and recent critical system events. |
| `Get-PrinterQueueStatus.ps1` | Lists installed printers and their queue status. |

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1 or PowerShell 7+
- Run with standard user permissions where possible. Some system details may require an elevated PowerShell session.

## Usage

Open PowerShell, navigate to the folder containing the scripts, and run:

```powershell
.\Test-NetworkConnectivity.ps1
.\Get-SystemHealth.ps1
.\Get-PrinterQueueStatus.ps1
```

If script execution is restricted by your organisation's policy, follow the approved IT process rather than changing the execution policy globally.

## Safety and privacy

These scripts are read-only diagnostic utilities. They do not change network settings, modify printers, delete files, or transmit data. Review scripts before running them in a production environment. Do not publish company names, internal IP addresses, credentials, logs, or other confidential information.

## Author

Rashid Abdulnazer
