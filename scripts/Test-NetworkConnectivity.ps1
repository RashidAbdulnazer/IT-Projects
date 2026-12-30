# Test-NetworkConnectivity.ps1
# Read-only checks for DNS resolution and outbound connectivity.

[CmdletBinding()]
param(
    [string[]]$Targets = @("1.1.1.1", "8.8.8.8", "github.com"),
    [int]$TimeoutSeconds = 3
)

Write-Host "Network connectivity check" -ForegroundColor Cyan
Write-Host "Computer: $env:COMPUTERNAME"
Write-Host "Date: $(Get-Date)"
Write-Host ""

foreach ($Target in $Targets) {
    $ResolvedAddresses = @()
    try {
        $ResolvedAddresses = [System.Net.Dns]::GetHostAddresses($Target) |
            ForEach-Object { $_.IPAddressToString }
        $DnsStatus = "OK"
    }
    catch {
        $DnsStatus = "FAILED"
    }

    $Ping = Test-Connection -ComputerName $Target -Count 1 -Quiet -ErrorAction SilentlyContinue
    $PingStatus = if ($Ping) { "Reachable" } else { "No ping response" }

    [PSCustomObject]@{
        Target          = $Target
        DNS             = $DnsStatus
        ResolvedAddress = ($ResolvedAddresses -join ", ")
        Connectivity    = $PingStatus
    }
}
