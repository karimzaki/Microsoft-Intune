# Harden Windows without breaking applications

Microsoft Defender gives you a list of security settings that are missing on your Windows computers. The easy way is to put all of them in one policy. If an application then stops working, you do not know which setting caused it. The better way is to make a few small policies, grouped by the kind of problem each can cause. This guide shows the groups, the order, and how to test them.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| NTLM | Old Windows sign-in method that attackers can misuse |
| Credential Guard | Windows feature that protects passwords in memory |

</details>

<img src="../visuals/09-settings-by-risk.png" alt="Six groups of settings, by risk" width="560">

## Six groups

Group the settings by one question: *what breaks if I am wrong?*

| Group | Examples | Breakage risk | Test these first |
|---|---|---|---|
| Browser | Password manager, background apps | Low | Shared devices |
| Office | Macro or add-in control | Medium | Finance workbooks |
| Firewall | All profiles on, inbound blocked by default | Medium | Peer-to-peer and vendor tools |
| Identity and credentials | Credential Guard, cached logons, lock screen | Medium | Smart cards, VPN, old drivers |
| Network and protocol | SMB signing, LLMNR, NTLM level, insecure guest logon | High | Old storage, scanners, legacy apps |
| Windows OS and remote management | WinRM basic authentication, RDP security, autoplay | High | Admin tools, scripts, monitoring agents |

Start with the low risk group and finish with the high risk groups.

## Method

| Step | What to do | Exit test |
|---|---|---|
| 1. Export | Export recommendations with ID, impact and exposed devices | One row per setting |
| 2. Find the owner | Check whether Group Policy, a baseline or another profile already sets it | One authority per setting |
| 3. Translate | Map each to a settings catalog setting | Every row has a setting or an accepted exception |
| 4. Build unassigned | Create profiles with no assignment | Reviewed by a second engineer |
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
