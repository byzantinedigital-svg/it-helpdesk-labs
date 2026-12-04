# Read-only reference toolkit. Review output before sharing.
$ErrorActionPreference = 'Stop'
function Show-Section($Title, [scriptblock]$Action) {
    Write-Output "`n=== $Title ==="
    try { & $Action | Out-String | Write-Output } catch { Write-Warning $_.Exception.Message }
}
Show-Section 'Operating system' { Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,LastBootUpTime }
Show-Section 'Hardware' { Get-CimInstance Win32_ComputerSystem | Select-Object Manufacturer,Model,@{n='RAM_GB';e={[math]::Round($_.TotalPhysicalMemory/1GB,2)}} }
Show-Section 'CPU' { Get-CimInstance Win32_Processor | Select-Object Name,LoadPercentage }
Show-Section 'Memory' { Get-CimInstance Win32_OperatingSystem | Select-Object TotalVisibleMemorySize,FreePhysicalMemory }
Show-Section 'Disks' { Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | Select-Object DeviceID,@{n='FreeGB';e={[math]::Round($_.FreeSpace/1GB,2)}} }
Show-Section 'Adapters' { Get-NetAdapter | Select-Object Name,Status,LinkSpeed }
Show-Section 'Services' { Get-Service Dhcp,Dnscache | Select-Object Name,Status,StartType }
Show-Section 'DNS' { Resolve-DnsName example.com -Type A }
Show-Section 'HTTPS' { Test-NetConnection example.com -Port 443 | Select-Object ComputerName,RemotePort,TcpTestSucceeded }
Show-Section 'Recent system errors' { Get-WinEvent -FilterHashtable @{LogName='System';Level=2;StartTime=(Get-Date).AddDays(-1)} -MaxEvents 10 | Select-Object TimeCreated,Id,ProviderName }
