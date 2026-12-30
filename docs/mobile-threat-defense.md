# Mobile threat defense for unenrolled phones

> Block company apps when a private phone is not safe.

## In plain words

A private phone can have a harmful app or connect to a dangerous network. Microsoft Defender can see this and tell Intune. Intune then blocks the company apps on that phone until it is safe. The phone does not need to be enrolled. This guide gives the setup order and the settings people often miss.

## Goal

Use Microsoft Defender for Endpoint risk to block company apps on a risky personal phone, without enrolling it.

## Build order

| Step | Action | Check |
|---|---|---|
| 1 | Connect Defender for Endpoint and Intune | Connector shows as available |
| 2 | Turn on the connector's app protection evaluation for **iOS** and **Android** separately | Both platform switches are on |
| 3 | Create a **Managed apps** configuration policy for Defender | `DefenderMAMConfigs` = `1` for Android |
| 4 | Add web protection keys | `antiphishing` and `vpn` |
| 5 | In the app protection policy, set **Max allowed device threat level** | Start with *Medium*, action *Block access* |
| 6 | Pilot, then tighten to *Low* or *Secured* | Support calls and false blocks reviewed |

## Decisions that save time

- Use **Managed apps** configuration for unenrolled devices. A *Managed devices* policy never reaches them.
- Set one value per key for each user. Intune does not resolve conflicts between app configuration policies.
- The VPN is local and used by web protection. Tell users before they see the prompt.
- *High* allows every threat level. It is only useful to force Defender activation.
- Do not start with *Wipe data*. A false signal then becomes a data loss ticket.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:08 and SE:10 |
| Cloud Adoption Framework | Secure |
| Zero Trust | Assume breach; verify explicitly |
| Microsoft cloud security benchmark | Endpoint Security (ES) |
| ISO/IEC 27001:2022 Annex A | A.8.1, A.8.7 |

## References

- [Defender on Android with app management](https://learn.microsoft.com/defender-endpoint/android-configure-mam)
- [Defender on iOS with app management](https://learn.microsoft.com/defender-endpoint/ios-install-unmanaged)
- [Threat defense for unenrolled devices](https://learn.microsoft.com/intune/device-security/mobile-threat-defense/enable-unenrolled-devices)

[Repository home](../README.md)
