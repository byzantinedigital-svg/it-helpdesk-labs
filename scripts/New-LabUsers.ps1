[CmdletBinding(SupportsShouldProcess=$true)]
param([Parameter(Mandatory)][string]$CsvPath,[Parameter(Mandatory)][string]$TargetOU)
Import-Module ActiveDirectory -ErrorAction Stop
$ou = Get-ADOrganizationalUnit -Identity $TargetOU -ErrorAction Stop
if ($ou.DistinguishedName -notlike 'OU=LabUsers,*') { throw 'Use a dedicated LabUsers OU.' }
foreach ($row in (Import-Csv -LiteralPath $CsvPath)) {
    $sam = $row.SamAccountName
    if ($sam -notmatch '^lab-[a-zA-Z0-9-]{1,15}$') { throw "Invalid lab account: $sam" }
    if (Get-ADUser -Filter "SamAccountName -eq '$sam'") { Write-Warning "Exists: $sam"; continue }
    if ($PSCmdlet.ShouldProcess($sam,'Create disabled lab account')) {
        New-ADUser -Name $sam -GivenName $row.GivenName -Surname $row.Surname -SamAccountName $sam -Path $ou.DistinguishedName -Enabled $false -ErrorAction Stop
    }
}
