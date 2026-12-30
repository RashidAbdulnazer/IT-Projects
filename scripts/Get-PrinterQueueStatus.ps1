# Get-PrinterQueueStatus.ps1
# Lists local and connected Windows printers and their current status.

Write-Host "PRINTER QUEUE STATUS" -ForegroundColor Cyan
Write-Host "Computer: $env:COMPUTERNAME"
Write-Host "Date: $(Get-Date)"
Write-Host ""

try {
    Get-Printer -ErrorAction Stop |
        Select-Object Name, DriverName, PortName, Shared, PrinterStatus, JobCount |
        Sort-Object Name |
        Format-Table -AutoSize
}
catch {
    Write-Error "Unable to retrieve printer information. Ensure the PrintManagement module is available and that you have permission."
}
