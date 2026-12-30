# Microsoft Intune

Private Microsoft security engineering knowledge repository for reusable, sanitized resources.

## Repository structure

| Directory | Purpose |
|---|---|
| [policies/](policies/) | Sanitized configuration and compliance policy JSON |
| [remediations/](remediations/) | Detection and remediation script pairs |
| [security-baselines/](security-baselines/) | Endpoint security baselines and exception templates |
| [docs/](docs/) | Deployment, validation and troubleshooting documentation |

## Contribution and security standards

- Never commit credentials, secrets, personal data, customer names or live tenant identifiers.
- Use sanitized samples and document prerequisites, permissions, supported versions and expected results.
- Test changes in a non-production environment; document validation, exceptions and rollback where applicable.
- Review changes and verify product guidance against [Microsoft Learn](https://learn.microsoft.com/intune/).
- Treat examples as draft until tested and approved for deployment.
