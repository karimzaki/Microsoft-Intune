<#
.SYNOPSIS
  Removes the consumer Microsoft Teams package for all users and from provisioning.
.NOTES
  Run as SYSTEM in 64-bit PowerShell. Leaves the work client (MSTeams) in place.
#>
$ErrorActionPreference = 'Stop'
try {
    # Remove it for users who already have it.
    Get-AppxPackage -AllUsers | Where-Object Name -EQ 'MicrosoftTeams' | Remove-AppxPackage -AllUsers
    # Remove it from the image, or every new user gets it again.
    Get-AppxProvisionedPackage -Online | Where-Object DisplayName -EQ 'MicrosoftTeams' |
        ForEach-Object { $null = Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName }
    Write-Output 'Consumer Teams removed'
    exit 0
} catch { Write-Output "Removal failed: $($_.Exception.Message)"; exit 1 }
