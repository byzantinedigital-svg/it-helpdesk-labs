[CmdletBinding()]
param([Parameter(Mandatory)][string[]]$ComputerName,[ValidateRange(1,65535)][int]$Port=443,[Parameter(Mandatory)][string]$OutputPath)
$results = foreach ($target in $ComputerName) {
    $ok = Test-NetConnection -ComputerName $target -Port $Port -InformationLevel Quiet -WarningAction SilentlyContinue
    [pscustomobject]@{Timestamp=(Get-Date).ToString('o'); Target=$target; Port=$Port; TcpReachable=$ok}
}
$results | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8 -Append
$results
