[CmdletBinding()]
param([Parameter(Mandatory)][string]$OutputPath)
$os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
$cs = Get-CimInstance Win32_ComputerSystem -ErrorAction Stop
$cpu = Get-CimInstance Win32_Processor -ErrorAction Stop
$result = [pscustomobject]@{Collected=(Get-Date).ToString('o'); OS=$os.Caption; Version=$os.Version; Manufacturer=$cs.Manufacturer; Model=$cs.Model; RAMGiB=[math]::Round($cs.TotalPhysicalMemory/1GB,2); CPU=($cpu.Name -join '; ')}
$result | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8
$result
