<#
.SYNOPSIS
  Detects outdated Microsoft Defender Antivirus components. Exit 1 = action needed.
.NOTES
  Run in 64-bit PowerShell as SYSTEM. Set the minimum versions from current Microsoft release notes.
  Platform, engine and signatures are separate versions. Never compare one with another.
#>
[CmdletBinding()]
param(
    [version]$MinimumPlatform = '0.0.0.0',
    [version]$MinimumEngine = '0.0.0.0',
    [int]$MaximumSignatureAgeDays = 2
)
try {
    $status = Get-MpComputerStatus -ErrorAction Stop
    if ($status.AMRunningMode -eq 'Not running') { Write-Output 'Defender Antivirus is not running. Investigate manually.'; exit 1 }
    # Check the three versions separately and report all of them.
    $issues = @(
        if ([version]$status.AMProductVersion -lt $MinimumPlatform) { "Platform $($status.AMProductVersion)" }
        if ([version]$status.AMEngineVersion -lt $MinimumEngine) { "Engine $($status.AMEngineVersion)" }
        $age = ((Get-Date) - $status.AntivirusSignatureLastUpdated).TotalDays
        if ($age -gt $MaximumSignatureAgeDays) { "Signatures $([math]::Round($age, 1)) days old" }
    )
    if ($issues) { Write-Output ('Outdated: ' + ($issues -join '; ')); exit 1 }
    Write-Output "OK: platform $($status.AMProductVersion), engine $($status.AMEngineVersion), signatures $($status.AntivirusSignatureVersion)"
    exit 0
} catch {
    Write-Output "Check failed: $($_.Exception.Message)"
    exit 1
}
