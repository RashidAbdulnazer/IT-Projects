# Get-SystemHealth.ps1
# Read-only Windows system health summary.

$OS = Get-CimInstance Win32_OperatingSystem
$Computer = Get-CimInstance Win32_ComputerSystem
$Disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

$Uptime = (Get-Date) - $OS.LastBootUpTime
$TotalMemoryGB = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)
$FreeMemoryGB = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)

Write-Host "SYSTEM HEALTH SUMMARY" -ForegroundColor Cyan
Write-Host "Computer: $env:COMPUTERNAME"
Write-Host "User: $env:USERNAME"
Write-Host "OS: $($OS.Caption) ($($OS.Version))"
Write-Host "Last boot: $($OS.LastBootUpTime)"
Write-Host "Uptime: $($Uptime.Days) days, $($Uptime.Hours) hours"
Write-Host "Memory: $FreeMemoryGB GB free / $TotalMemoryGB GB total"
Write-Host ""

Write-Host "LOCAL DISK CAPACITY" -ForegroundColor Cyan
$Disks | Select-Object DeviceID,
    @{Name="SizeGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
    @{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
    @{Name="FreePercent";Expression={if ($_.Size -gt 0) {[math]::Round(($_.FreeSpace / $_.Size) * 100, 1)} else {0}}} |
    Format-Table -AutoSize

Write-Host "RECENT CRITICAL SYSTEM EVENTS (last 24 hours)" -ForegroundColor Cyan
$Since = (Get-Date).AddHours(-24)
try {
    Get-WinEvent -FilterHashtable @{ LogName = "System"; Level = 1, 2; StartTime = $Since } -MaxEvents 10 -ErrorAction Stop |
        Select-Object TimeCreated, Id, ProviderName, LevelDisplayName, Message |
        Format-List
}
catch {
    Write-Host "No matching events found, or access was denied."
}
