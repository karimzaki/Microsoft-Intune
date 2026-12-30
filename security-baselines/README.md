# Project: 31 recommendations, six profiles

> How 31 missing security settings became six safe policies.

## In plain words

Microsoft Defender gave us a list of 31 security settings that were missing on Windows computers. The easy way is to put all 31 in one policy. If an application then stops working, you do not know which of the 31 settings caused it. So I divided them into six groups, by the kind of problem each could cause. This guide shows the groups, the order, and how to test them.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| NTLM | Old Windows sign-in method that attackers can misuse |
| Credential Guard | Windows feature that protects passwords in memory |

</details>

<img src="../visuals/09-31-settings.png" alt="31 settings in six groups by risk" width="560">

## The situation

Defender Vulnerability Management returned 31 configuration recommendations for Windows devices. A single profile would have been quick to build and impossible to troubleshoot. I grouped the settings by *what breaks if I am wrong*.

## The six profiles

| Profile | Settings | Examples | Breakage risk | Pilot focus |
|---|---|---|---|---|
| Network and protocol | 11 | SMB signing, LLMNR, NTLM level, insecure guest logon | High | Old storage, scanners, legacy apps |
| Windows OS and remote management | 8 | WinRM basic authentication, RDP security, autoplay | High | Admin tools, scripts, monitoring agents |
| Firewall | 5 | All profiles on, inbound blocked by default | Medium | Peer-to-peer and vendor tools |
| Identity and credentials | 4 | Credential Guard, cached logons, lock screen | Medium | Smart cards, VPN, old drivers |
| Browser | 2 | Password manager, background apps | Low | Shared devices |
| Office | 1 | Macro or add-in control | Medium | Finance workbooks |

Counts describe the project. Your tenant will return a different set.

## Method

| Step | What to do | Exit test |
|---|---|---|
| 1. Export | Export recommendations with ID, impact and exposed devices | One row per setting |
| 2. Find the owner | Check whether Group Policy, a baseline or another profile already sets it | One authority per setting |
| 3. Translate | Map each to a settings catalog setting | Every row has a setting or an accepted exception |
| 4. Build unassigned | Create profiles with **no assignment** | Reviewed by a second engineer |
| 5. Pilot | IT, then one device per business unit, then 10% | No open blocker for a week |
| 6. Measure | Run [configuration-progress.kql](configuration-progress.kql) | Failing devices fall, not only policy success |
| 7. Expand | Ring by ring, high-risk profiles last | Rollback tested once |

## Pilot these settings on their own

- **NTLM level and LAN Manager hash.** Old file servers and printers fail quietly.
- **SMB signing required.** Test each storage device before the policy, not after.
- **WinRM.** Hardening it can stop your own deployment tools.
- **Credential Guard.** Choose *Enabled without lock* while piloting so it can be turned off remotely. It is on by default from Windows 11 22H2 on eligible devices.

## When a setting shows as missing

A missing PIN or Windows Hello policy is not always a conflict. Check in order: assignment, scope (user or device), delivery to the configuration service provider on the device, then conflict. I start on the device because the portal shows only what it was told.

**Way back:** remove the pilot group from one profile. Some settings stay behind after unassignment, so record the original value and be ready to set it explicitly.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:01 and SE:08; Operational Excellence through safe deployment |
| Cloud Adoption Framework | Secure, Govern and Manage |
| Zero Trust | Verify explicitly; assume breach |
| Microsoft cloud security benchmark | Posture and Vulnerability Management (PV), Endpoint Security (ES) |
| ISO/IEC 27001:2022 Annex A | A.8.1, A.8.8, A.8.9 |

## References

- [Settings catalog](https://learn.microsoft.com/intune/intune-service/configuration/settings-catalog)
- [Security baselines](https://learn.microsoft.com/intune/intune-service/protect/security-baselines)
- [Configure Credential Guard](https://learn.microsoft.com/windows/security/identity-protection/credential-guard/configure)

[Repository home](../README.md)
