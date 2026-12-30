<#
.SYNOPSIS
  Requests Defender Antivirus security intelligence and engine updates.
.NOTES
  Run in 64-bit PowerShell as SYSTEM. Platform updates arrive through Windows Update or your update tool;
  this script reports the platform version but does not install it. It never restarts the device.
#>
[CmdletBinding()]
param()
try {
    # The newest platform folder has the current MpCmdRun.exe. The old path is the fallback.
    $tool = Get-ChildItem "$env:ProgramData\Microsoft\Windows Defender\Platform\*\MpCmdRun.exe" -ErrorAction SilentlyContinue |
        Sort-Object { [version](($_.Directory.Name -split '-')[0]) } -Descending |
        Select-Object -First 1 -ExpandProperty FullName
    if (-not $tool) { $tool = "$env:ProgramFiles\Windows Defender\MpCmdRun.exe" }
    $process = Start-Process -FilePath $tool -ArgumentList '-SignatureUpdate' -Wait -PassThru -WindowStyle Hidden
    $status = Get-MpComputerStatus -ErrorAction Stop
    Write-Output "Exit $($process.ExitCode); engine $($status.AMEngineVersion); signatures $($status.AntivirusSignatureVersion); platform $($status.AMProductVersion)"
    if ($process.ExitCode -ne 0) { exit 1 }
    exit 0
} catch {
    Write-Output "Update failed: $($_.Exception.Message)"
    exit 1
}
