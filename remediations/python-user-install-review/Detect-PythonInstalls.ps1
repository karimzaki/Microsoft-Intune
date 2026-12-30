<#
.SYNOPSIS
  Reports per-user Python installations so unsupported versions can be retired. Exit 1 = below minimum.
.NOTES
  Run with the signed-in user's credentials. Per-user installs live in HKCU, which SYSTEM cannot see.
#>
[CmdletBinding()]
param([version]$MinimumVersion = '3.10')
$roots = 'HKCU:\Software\Python\PythonCore', 'HKLM:\Software\Python\PythonCore'
# Python writes one registry key per version, for example 3.9 or 3.12-32.
$found = foreach ($root in $roots) {
    if (Test-Path $root) {
        Get-ChildItem $root | ForEach-Object {
            if ($_.PSChildName -match '^(\d+\.\d+)') { [pscustomobject]@{ Version = [version]$Matches[1]; Hive = $root.Substring(0, 4) } }
        }
    }
}
$old = @($found | Where-Object Version -LT $MinimumVersion)
if ($old) { Write-Output ('Below minimum: ' + (($old | ForEach-Object { "$($_.Version) $($_.Hive)" }) -join '; ')); exit 1 }
Write-Output "OK: $(@($found).Count) installation(s)"
exit 0
