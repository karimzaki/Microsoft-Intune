<#
.SYNOPSIS
  Detects the consumer Microsoft Teams package. Exit 1 = found.
.NOTES
  Run as SYSTEM in 64-bit PowerShell. 'MicrosoftTeams' is the consumer package.
  'MSTeams' is the work client and must never be matched.
#>
try {
    # Installed for a user, or waiting to be installed for the next new user.
    $installed = Get-AppxPackage -AllUsers -ErrorAction Stop | Where-Object Name -EQ 'MicrosoftTeams'
    $provisioned = Get-AppxProvisionedPackage -Online -ErrorAction Stop | Where-Object DisplayName -EQ 'MicrosoftTeams'
    if ($installed -or $provisioned) { Write-Output "Found: installed=$(@($installed).Count), provisioned=$(@($provisioned).Count)"; exit 1 }
    Write-Output 'Not present'
    exit 0
} catch { Write-Output "Check failed: $($_.Exception.Message)"; exit 0 }
