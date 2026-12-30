# Microsoft Intune

Microsoft Intune sends security settings to computers and phones. The difficult part is to improve security without breaking the applications people need. This repository shows how I group settings, test them on a few devices, fix common problems with small scripts, and protect company data on private devices.

## Portfolio and publishing

- [Project and concept showcase](portfolio/README.md) — curated project briefs, WordPress article outlines and LinkedIn descriptions.
- [Master portfolio catalog](https://github.com/karimzaki/Security-Architecture/blob/main/portfolio/catalog.md) — cross-repository project index and publication workflow.

Technical resources remain the source of truth. Portfolio entries are drafts for review, not claims of public release or production validation.

## Where to start

1. Turn findings into profiles with the [hardening project](security-baselines/README.md).
2. Pick a [remediation](remediations/README.md) and test it on one device.
3. For personal devices, read the [BYOD design](docs/byod-app-protection.md), then add [mobile threat defense](docs/mobile-threat-defense.md).

## Contents

| Area | What is there |
|---|---|
| [Hardening project](security-baselines/README.md) | Six groups of Windows settings, with risk and test order |
| [Rollout query](security-baselines/configuration-progress.kql) | Measures the result on the device, not in the policy report |
| [Remediations](remediations/README.md) | Three detection and remediation pairs |
| [BYOD app protection](docs/byod-app-protection.md) | Windows and mobile access without enrollment |
| [Mobile threat defense](docs/mobile-threat-defense.md) | Defender signal for unenrolled phones |
| [Policy standard](policies/README.md) | Naming, assignment and conflict rules |

## Before you use it

Replace the values in `<ANGLE_BRACKETS>` with your own and try everything in a test environment first. The queries are checked with Microsoft's KQL parser and the scripts with the PowerShell parser (December 2026), but they have not been run in your tenant.

I write these guides from my experience with Microsoft security. The examples are general and do not describe a specific organization. I also check designs against the Well-Architected Framework, the Cloud Adoption Framework, Zero Trust and the Microsoft cloud security benchmark; [Security-Architecture](https://github.com/karimzaki/Security-Architecture) explains how.

## My other repositories

| Repository | Subject |
|---|---|
| [isoc](https://github.com/karimzaki/isoc) | SOC runbooks, hunting and practical scenarios |
| [Microsoft-Entra-ID](https://github.com/karimzaki/Microsoft-Entra-ID) | Identity, Conditional Access and privileged roles |
| [Active-Directory](https://github.com/karimzaki/Active-Directory) | AD hardening and domain controller modernization |
| [Microsoft-Sentinel](https://github.com/karimzaki/Microsoft-Sentinel) | Analytics rules, cost and coverage |
| [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR) | Exposure, custom detections and XDR operations |
| [Microsoft-Purview](https://github.com/karimzaki/Microsoft-Purview) | Labels, DLP and Endpoint DLP |
| [exchangeonline](https://github.com/karimzaki/exchangeonline) | Mail security and migrations |
| [Security-Automation](https://github.com/karimzaki/Security-Automation) | Safe automation patterns and scripts |
| [Security-Architecture](https://github.com/karimzaki/Security-Architecture) | Framework model, decisions and field lessons |

Karim Zaki, Microsoft security architect. These are my own views. Corrections are welcome: open an issue.
