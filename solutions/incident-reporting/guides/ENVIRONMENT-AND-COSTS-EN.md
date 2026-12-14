# Environment and cost: the facts on 14 December 2026

This repository used to say that the **Power Apps Developer Plan** is free and provisions a developer environment for you. **That is no longer true**, and it changed a month ago. The page that used to say it now opens with a warning.

## What changed, per Microsoft's documentation

| Date | What happened |
|---|---|
| **15 November 2026** | Signing up for the Developer Plan **no longer creates an environment**. No new unmanaged developer environments from Power Apps, the admin center, PowerShell or the CLI. |
| **15 December 2026** | Existing unmanaged developer environments are suspended. Their apps, flows and data stop being available. |
| **15 January 2027** | Suspended environments are deleted. |

Sources: the "Deprecation of unmanaged developer environments and the Power Apps Developer Plan" section of `important-changes-coming`, and the Developer Plan page itself. Links are in [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md).

The developer environment type still exists, but **only as a managed environment**. Managed Environments use rights are **not included** in the Developer Plan. So even holding a Developer Plan, you need a paid licence to run apps and flows in a managed developer environment.

## What that means for you

**"Free forever to try" is no longer true.** What is still true and documented:

> **The Power Apps 30-day free trial.** It gives you Dataverse, premium connectors, Power Automate, model-driven apps and environment management. The official page still says so, and has not been withdrawn.

The same page says you can create a free Microsoft Entra account from the signup screen if you do not have a work or school email.

## The three realistic paths

| Path | What it gives you | What it costs | For whom |
|---|---|---|---|
| **1. 30-day trial** | Everything this guide needs | Nothing | Anyone who wants to build and learn now |
| **2. A company environment** | A managed developer environment or a sandbox | Your employer's licence | Anyone in an organisation that already has licences |
| **3. A paid licence** | Continued use | Per licence (see `docs/LICENSING-AR.md` in the repo) | Anyone running this for real |

**Practical advice:** read the whole guide first, then start the trial. Thirty days is thirty days, and the hour you lose to signup does not come back. When you finish, **export the solution** before the trial ends so you can import it somewhere else.

## What costs money in this solution, and at which step

| Item | Free? | Note |
|---|---|---|
| Power Apps + Dataverse in the trial | Yes, 30 days | A licence after that |
| Dataverse connector | **Premium** | Needs a Power Apps or Power Automate licence; the trial covers it |
| Approvals connector | Standard | Any licence |
| Office 365 Outlook / Teams / Planner | Standard | Any licence |
| Power BI Desktop | Free | To build on your machine |
| Publishing and sharing a Power BI report | **Paid** | Needs Pro, PPU, or Premium/Fabric capacity |
| TDS endpoint for the connector | Free | An environment setting, not a licence |
| Direct camera capture, offline use | Not included | Not a money problem: it is not built |

## Trial limits

- **750 flow runs a month** and **2 GB** of database. The arithmetic is in [`../flows/FLOWS.md`](../flows/FLOWS.md).
- The trial is **for learning and testing, not production**. A live site that depends on it will stop mid-month.
- When the trial ends, the app and flows stop. The data stays in the environment until it is deleted, but access closes.

## What the older repository text needs corrected

- "A free Power Apps Developer Plan account: a development environment, Dataverse 2 GB, 750 flow runs" — the numbers are right, but **environment creation stopped**. It needs the note that this ended on 15 November 2026.
- Anywhere that says "start with the free developer environment" should become "start with the 30-day trial, or a managed environment from your company".

This file is the reference for the whole solution, and the guide is built on what it says.
