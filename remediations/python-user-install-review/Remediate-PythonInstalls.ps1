<#
.SYNOPSIS
  Removes per-user Python versions below the minimum with winget. Reports only unless -Apply is set.
.NOTES
  Run with the signed-in user's credentials. Developers may depend on an old version: use an exclusion group.
#>
[CmdletBinding()]
param([version]$MinimumVersion = '3.10', [switch]$Apply)
$winget = Get-Command winget.exe -ErrorAction SilentlyContinue
if (-not $winget) { Write-Output 'winget is not available for this user'; exit 1 }
$failed = 0
$root = 'HKCU:\Software\Python\PythonCore'
if (Test-Path $root) {
    foreach ($key in Get-ChildItem $root) {
        if ($key.PSChildName -notmatch '^(\d+\.\d+)') { continue }
        $version = $Matches[1]
        if ([version]$version -ge $MinimumVersion) { continue }
        # winget package names follow the version, for example Python.Python.3.9.
        $id = "Python.Python.$version"
        # Without -Apply the script only writes what it would remove.
        if (-not $Apply) { Write-Output "Would remove $id"; continue }
        & $winget.Source uninstall --id $id --exact --silent --scope user --accept-source-agreements | Out-Null
        if ($LASTEXITCODE -ne 0) { $failed++; Write-Output "Failed: $id ($LASTEXITCODE)" } else { Write-Output "Removed $id" }
    }
}
if ($failed) { exit 1 }
exit 0
