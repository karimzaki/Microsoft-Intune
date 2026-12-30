# Remediations

> Three small script pairs that find a problem on a computer and fix it.

## In plain words

A remediation is a pair of small scripts that Intune runs on each computer. The first script checks for a problem. If it finds one, the second script fixes it. This page has three pairs: an old antivirus version, the personal version of Teams, and old Python installations.

| Package | Context | Purpose |
|---|---|---|
| [Defender Antivirus version](defender-antivirus-version/Detect-DefenderVersion.ps1) ([fix](defender-antivirus-version/Remediate-DefenderVersion.ps1)) | SYSTEM, 64-bit | Finds stale platform, engine or signatures |
| [Consumer Teams removal](teams-personal-removal/Detect-TeamsPersonal.ps1) ([fix](teams-personal-removal/Remediate-TeamsPersonal.ps1)) | SYSTEM, 64-bit | Removes the personal client only |
| [Old Python versions](python-user-install-review/Detect-PythonInstalls.ps1) ([fix](python-user-install-review/Remediate-PythonInstalls.ps1)) | Signed-in user | Retires unsupported per-user installs; reports only until you add `-Apply` |

## Lessons behind the scripts

- **Three versions, not one.** Defender platform, engine and signatures update separately. A finding about the platform is not fixed by a signature update.
- **Parameters, not constants.** A hard-coded version is wrong next month. Set the minimum from the release notes at deployment.
- **Names matter.** `MicrosoftTeams` is the consumer package. `MSTeams` is the work client. A wildcard removes both.
- **Context matters.** SYSTEM cannot see a per-user Python installation.
- **One update authority.** Do not target the same device with Enterprise App Catalog and Python Install Manager.

## Deploy

1. In the Intune admin center open **Devices > Manage devices > Scripts and remediations**.
2. Upload both files, encoded in UTF-8. Turn on **Run script in 64-bit PowerShell** where the table says so.
3. Assign to a pilot group, daily.
4. Read the detection output before adding the remediation script.

Requires enrolled devices and a Windows Enterprise E3 or E5 class license. Never put a restart or a secret in these scripts.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Operational Excellence; Security SE:08 |
| Cloud Adoption Framework | Manage and Secure |
| Zero Trust | Assume breach |
| Microsoft cloud security benchmark | Endpoint Security (ES), Posture and Vulnerability Management (PV) |
| ISO/IEC 27001:2022 Annex A | A.8.7, A.8.8 |

## References

- [Remediations](https://learn.microsoft.com/intune/intune-service/fundamentals/remediations)
- [Defender Antivirus updates](https://learn.microsoft.com/defender-endpoint/microsoft-defender-antivirus-updates)

[Repository home](../README.md)
