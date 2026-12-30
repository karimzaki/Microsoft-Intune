# BYOD without enrollment

> Protect company data on a private device without taking control of the device.

## In plain words

BYOD means that people use their own phone or laptop for work. The company must protect its data, but it should not control a private device. Intune can protect only the work apps and the work browser profile. This guide explains the design, the message that worries users, and how to test it.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Conditional Access | Rules in Entra ID that decide who can sign in, from where and with what proof |
| BYOD | Bring your own device: private devices used for work |
| MDM | Mobile device management: full control of a device |

</details>

## The problem

People want mail and files on personal devices. Enrollment gives control the company does not need and users do not accept. The answer is to manage the app and the session.

## Design

| Layer | Windows | iOS and Android |
|---|---|---|
| Access path | Microsoft Edge work profile | Protected Microsoft 365 apps |
| Gate | Conditional Access: require app protection policy | Conditional Access: require app protection policy |
| Data rule | Block save, print and paste to personal locations | Block backup, save-as and paste to personal apps |
| Health | Windows Security Center threat level | [Defender mobile threat defense](mobile-threat-defense.md) |
| Leaver | Selective wipe of company data | Selective wipe of company data |

## What confuses users

> "Allow my organization to manage my device" sounds like enrollment. It is not.

On a personal device that has enrollment blocked, accepting it registers the device in Entra ID. App protection needs that registration. It gives no full device wipe and no view of personal files. Put this in the user guide, with a screenshot from your own tenant.

**Turning off the MDM enrollment prompt improves the experience. It is not the fix for failed app protection.** When enrollment into app protection fails, check these first:

1. The user has an Intune license and is in the policy group.
2. The user signed in to an Edge **work profile**, not only to a website.
3. The user accepted the registration prompt.
4. The Conditional Access policy targets the browser on Windows.

## Test plan

| Test | Expected |
|---|---|
| Open mail in Edge work profile | Allowed after registration |
| Open mail in another browser | Blocked with guidance |
| Download a file | Blocked or saved only to an approved location |
| Paste to a personal app | Blocked |
| Selective wipe | Company data removed, personal data untouched |

For the most sensitive files, stop here and add the [label-based block](https://github.com/karimzaki/Microsoft-Purview).

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:03 and SE:05; tradeoff with user experience |
| Cloud Adoption Framework | Secure and Manage |
| Zero Trust | Verify explicitly; least privilege |
| Microsoft cloud security benchmark | Identity Management (IM), Data Protection (DP), Endpoint Security (ES) |
| ISO/IEC 27001:2022 Annex A | A.6.7, A.8.1 |

## References

- [Windows app protection](https://learn.microsoft.com/intune/intune-service/apps/protect-mam-windows)
- [Require app protection on Windows](https://learn.microsoft.com/entra/identity/conditional-access/policy-all-users-windows-app-protection)

[Repository home](../README.md)
