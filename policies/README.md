# Policy standard

> Naming and working rules for device policies.

## In plain words

When many people create policies, names become unclear and settings conflict. This page gives a simple naming pattern and seven rules that keep device policies easy to understand.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Conditional Access | Rules in Entra ID that decide who can sign in, from where and with what proof |

</details>

## Naming

`<Platform>-<Type>-<Purpose>-<Ring>` for example `WIN-SC-NetworkProtocol-Pilot`.

| Type | Meaning |
|---|---|
| SC | Settings catalog |
| ES | Endpoint security |
| CP | Compliance policy |
| APP | App protection |
| REM | Remediation |

## Rules

1. One setting has one authority: Intune, Group Policy or Configuration Manager.
2. Create unassigned, review, then assign to the pilot.
3. Assign device settings to device groups and user settings to user groups.
4. Use filters for ownership and platform instead of many groups.
5. Every exclusion has an owner and an end date.
6. Compliance policy reports risk. Conditional Access enforces it. Test both together.
7. Export the profile before each change.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Operational Excellence; Security SE:01 |
| Cloud Adoption Framework | Govern and Manage |
| Zero Trust | Verify explicitly |
| Microsoft cloud security benchmark | Posture and Vulnerability Management (PV) |
| ISO/IEC 27001:2022 Annex A | A.8.9, A.8.32 |

## References

- [Assignment filters](https://learn.microsoft.com/intune/intune-service/fundamentals/filters)

[Repository home](../README.md)
