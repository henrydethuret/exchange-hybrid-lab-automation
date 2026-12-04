# Exchange Server 2019 Hybrid Lab Automation

> **Historical engineering project (December 2025 to March 2026).** The original laboratory has been decommissioned. This repository documents work performed and preserves selected automation for review, **not for production deployment**.

## Overview

This project documents hands-on work with Exchange Server 2019 CU15, Active Directory, Windows Server, PowerShell 5.1, and Microsoft 365 / Exchange Online in a virtualized lab. The work evolved from Exchange installation and troubleshooting to directory preparation, lab-user provisioning, mail-flow simulation, reporting, and hybrid health-check tooling.

The available file dates and script names support this development sequence. They do **not**, by themselves, prove that every script executed successfully or that end-to-end hybrid mail flow was validated. The lab owner reports that the environment was operational; execution logs and outputs should be reviewed before making narrower success claims.

## What the work explored

- Exchange 2019 CU15 installation media handling in a KVM-hosted environment, including ISO mount/copy workarounds.
- Remote-access-conscious network checks and DNS configuration.
- Active Directory readiness and Exchange schema/domain preparation.
- Exchange Mailbox role deployment and initial messaging configuration.
- Lab account creation, mailbox provisioning, and scripted message generation.
- Exchange Online / hybrid reporting and health diagnostics.

## Development chronology

| Period | Artifacts observed | Interpretation |
| --- | --- | --- |
| Dec 18–20, 2025 | `ExchangeSetup.log`, Exchange configuration notes | Installation and configuration activity |
| Jan 18, 2026 | `Build-Hybrid.ps1`, timestamped build logs | Iterative deployment attempts |
| Jan 19, 2026 | `Build-Hybrid-SAFE.ps1` | Network-aware installer iteration |
| Jan 20–21, 2026 | Exchange OneShot installer, AD/Exchange repair scripts | Troubleshooting and installation automation |
| Jan 21–26, 2026 | Lab-user generation/import, mailbox reports, mail-traffic script versions | Provisioning and test-tool development |
| Jan 27–30, 2026 | Exchange Online message-statistics scripts | Reporting development |
| Mar 6, 2026 | Hybrid health-check scripts | Later diagnostic-tool development |

*Dates are file modification dates from the archived inventory, not independently verified execution timestamps. Raw logs have not yet been audited for milestone evidence.*

## Repository scope

```text
README.md
scripts/
  Build-Hybrid-SAFE.historical.ps1
```

The included script is a **sanitized historical reference**. It retains representative logic, but is deliberately blocked from execution. The source lab script is preserved privately and is not published verbatim.

## Important limitations and safety notes

- **Do not execute the historical script.** It contains an explicit guard to prevent accidental execution.
- The original automation was written for a specific environment and may contain implementation errors; it is not an installation recipe.
- The original script expects a domain controller and attempts to install Exchange on it. This should not be treated as a recommended architecture.
- DNS changes can disrupt Active Directory and remote connectivity.
- The original media-copy routine can remove an existing setup directory. This operation is preserved only as a commented historical excerpt in the public version.
- The original schema-check logic and setup-path selection require correction and validation.
- No integration tests are possible against the decommissioned lab. Static review is not functional validation.
- No production tenant data, credentials, private keys, or raw environment logs are included.

## Future work

A future, separate project may rebuild a disposable lab and replace historical scripts with modular, parameterized, tested automation. That work should be clearly distinguished from this archive.

## Security and contribution policy

Do not submit real domain names, tenant identifiers, IP addresses, credentials, certificates with private keys, user lists, or raw installation logs. Review any contribution before publishing.

## Author

Henry de Thuret. This repository is a technical portfolio artifact documenting historical hands-on engineering work.
