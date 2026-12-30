# Microsoft Intune: from recommendation to enforced setting

> A green policy report means the policy arrived. It does not mean the device is safe.

Endpoint teams often receive a list of security recommendations and turn it into one large policy. The first application that breaks then blocks the whole list. This repository shows how I split that work: small profiles, clear pilots, remediations with version logic, and a personal device design that does not need enrollment.

## Start here

1. Turn findings into profiles with the [hardening project](security-baselines/README.md).
2. Pick a [remediation](remediations/README.md) and test it on one device.
3. For personal devices, read the [BYOD design](docs/byod-app-protection.md), then add [mobile threat defense](docs/mobile-threat-defense.md).

## What is inside

| Area | What you get |
|---|---|
| [Hardening project](security-baselines/README.md) | 31 recommendations reduced to six profiles, with pilot risk |
| [Rollout query](security-baselines/configuration-progress.kql) | Measures the result on the device, not in the policy report |
| [Remediations](remediations/README.md) | Three detection and remediation pairs |
| [BYOD app protection](docs/byod-app-protection.md) | Windows and mobile access without enrollment |
| [Mobile threat defense](docs/mobile-threat-defense.md) | Defender signal for unenrolled phones |
| [Policy standard](policies/README.md) | Naming, assignment and conflict rules |

## How the content is built

1. **Problem first.** Each guide starts from a situation met in real delivery work, with every identifying detail removed.
2. **Decision, then configuration.** The reason for a control comes before the setting.
3. **Safe rollout.** Report-only or audit mode, a pilot, a success test and a way back.
4. **Framework check.** Designs are reviewed against the Well-Architected Framework (WAF), Cloud Adoption Framework (CAF), Zero Trust and the Microsoft cloud security benchmark. The method is in [Security-Architecture](https://github.com/karimzaki/Security-Architecture).

**Validation status (December 2026):** KQL passes the Kusto parser against columns published on Microsoft Learn, and PowerShell passes the PowerShell 7 parser. Nothing here has been run against your tenant. Test it before production.

**Privacy:** no customer names, users, devices, addresses, tenant IDs or evidence. Values in `<ANGLE_BRACKETS>` are placeholders.

## Related repositories

| Repository | Focus |
|---|---|
| [isoc](https://github.com/karimzaki/isoc) | SOC runbooks, hunting and anonymized cases |
| [Microsoft-Entra-ID](https://github.com/karimzaki/Microsoft-Entra-ID) | Identity, Conditional Access and privileged roles |
| [Active-Directory](https://github.com/karimzaki/Active-Directory) | AD hardening and domain controller modernization |
| [Microsoft-Sentinel](https://github.com/karimzaki/Microsoft-Sentinel) | Analytics rules, cost and coverage |
| [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR) | Exposure, custom detections and XDR operations |
| [Microsoft-Purview](https://github.com/karimzaki/Microsoft-Purview) | Labels, DLP and Endpoint DLP |
| [exchangeonline](https://github.com/karimzaki/exchangeonline) | Mail security and migrations |
| [Security-Automation](https://github.com/karimzaki/Security-Automation) | Safe automation patterns and scripts |
| [Security-Architecture](https://github.com/karimzaki/Security-Architecture) | Framework model, decisions and field lessons |

## Author

**Karim Zaki**, Microsoft security architect. I design and run Microsoft security for hybrid environments. These are my working notes, written so another engineer can use them.

Views are my own. Microsoft product names belong to Microsoft.
