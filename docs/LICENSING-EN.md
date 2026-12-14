# Licensing: what is open, what is free, what is paid

[العربية](LICENSING-AR.md) | [English](LICENSING-EN.md)

This file exists so you can make a decision on correct information before promising a solution or drafting a budget. Every figure here was checked against Microsoft's or the issuing body's own page on **14 December 2026**. Prices move; re-check the link before you commit a budget to it.

---

## 1. The platform itself is not open source

Power Platform is a commercial Microsoft product. You buy the right to use it, not the code.

| Plan | Cost | Important notes |
|---|---|---|
| **Power Apps Developer Plan** | Free | Development and testing only. Gives 2 GB of Dataverse and 750 automation runs a month. **Not** for running a real solution for a team. |
| **Power Apps Premium** | $20/user/month, paid yearly | Unlimited apps for the licensed user, premium connectors, Dataverse. There is a $12 rate at 2,000+ seats. |
| **Power Apps per app** | — | Microsoft stopped selling this SKU to new customers from **2 January 2026** in some purchasing channels. Any article calling it the cheap option is out of date. |
| **Power Automate Premium** | Per user | Unlocks premium connectors (e.g. SQL Server), RPA and governance features. |
| **Power Automate Process** | Per process | For automation that runs unattended. |
| **Power BI Free** | Free | You can build reports but you **cannot share** them. |
| **Power BI Pro** | $14/user/month, paid yearly | Publish and share reports. |
| **Power BI Premium Per User** | $24/user/month, paid yearly | Larger models, more frequent refreshes. |
| **Copilot Studio** | Consumption | Billed in Copilot Credits as the agent is used. |

Verification links:
- Licensing overview: `https://learn.microsoft.com/en-us/power-platform/admin/pricing-billing-skus`
- Power Apps pricing: `https://www.microsoft.com/en-us/power-platform/products/power-apps/pricing`
- Power BI pricing: `https://www.microsoft.com/en-us/power-platform/products/power-bi/pricing`
- Power Automate licence types: `https://learn.microsoft.com/en-us/power-platform/admin/power-automate-licensing/types`
- Copilot Studio licensing: `https://learn.microsoft.com/en-us/microsoft-copilot-studio/requirements-licensing-subscriptions`

---

## 2. Connectors: the detail that derails projects

Every connector is documented as **Standard** or **Premium**. If a solution depends on a premium connector, every user of that solution needs a premium licence (or a process licence for unattended automation).

| Connector | Class (verified) | HSE use |
|---|---|---|
| Approvals | **Standard** | Permit-to-work and corrective-action approvals |
| SharePoint | **Standard** | Incident photos and attachments |
| Microsoft Forms | **Standard** | Site report intake forms |
| Planner | **Standard** | Task tracking |
| **SQL Server** | **Premium** | Reading or writing a database you already run |
| Dataverse | covered by a Power Apps Premium licence | The solution's database |

Full reference: `https://learn.microsoft.com/en-us/connectors/connector-reference/` (each connector's page states its class).

**Practical rule:** before committing, open the connector page and read the Class row. If it says Premium, put the licence cost in the budget up front.

---

## 3. Open-source licences: what each one means

Every tool in `tooling/` carries its licence. These are the ones you will meet:

| Licence | What you may do | What to watch |
|---|---|---|
| **MIT** | Use, modify, redistribute, even inside a commercial product, keeping the notice | The most permissive; most Microsoft tooling here is MIT |
| **Apache-2.0** | Like MIT, plus an explicit patent grant | Keep the notices |
| **GPL-3.0** | Use and modify freely, **but** if you distribute a modified version you must publish the source under the same licence | Internal use inside your company is not distribution. You cannot ship GPL code inside a closed commercial product you distribute |
| **LGPL-3.0** | Like GPL but easier to link with closed components | XrmToolBox uses an LGPL connection library |
| **AGPL-3.0** | Like GPL, extended to network services | Offering a service built on AGPL code obliges you to make the code available |
| **Ms-RL** | Microsoft Reciprocal Licence: modify and use; distributing modified files requires sharing those files' changes | DAX Studio uses it |
| **CC-BY-4.0** | For text/content, not code; use with attribution | Microsoft's documentation source on GitHub |

**Note:** XrmToolBox is GPL-3.0 and most of its plugins are too. Using it inside your company as an admin tool is fine. Distributing a modified copy alongside your own product means reading the licence first.

---

## 4. Safety standards and references

| Reference | Paid? | Note |
|---|---|---|
| **ISO 45001:2018** | **Paid** — CHF 196 on ISO's site | The standard itself is not free. You can build on its principles; the official text is purchased. Source: `https://www.iso.org/standard/63787.html` |
| **OiRA** (EU risk assessment tools) | **Free** | Free interactive tools for small and medium businesses from the European safety agency: `https://oira.osha.europa.eu` |
| **RIDDOR** (UK) | **Free** | Guidance and forms under the Open Government Licence v3: `https://www.hse.gov.uk/riddor/` |
| **OSHA** (US) | **Free** | Forms 300, 300A, 301, and published ITA data: `https://www.osha.gov/injuryreporting` |
| ANSI, BS and ASTM standards | **Paid** | Like ISO: the reference is purchased |

---

## 5. What actually costs money in a typical HSE build

| Item | Paid? | Why |
|---|---|---|
| Power Apps licences for the people using the app | **Yes** | Every user of the solution needs a licence |
| Power Automate licences if a premium connector or RPA is used | **Depends** | Standard connectors alone often avoid it |
| Power BI Pro to share reports | **Yes** | The free account cannot share |
| Copilot Studio | **Yes** | Credits |
| Extra Dataverse capacity | **Possibly** | If photos and attachments pile up |
| The open-source tools in this repository | **No** | Free, provided the licence is respected |
| A safety management system built on ISO 45001 | **Yes** | The standard and its text are paid |

---

## 6. How to check for yourself

- Any tool: open its GitHub page and open the `LICENSE` file. No licence file means it cannot be called open source (for example `MscrmTools/PluginRegistration`).
- Any connector: `learn.microsoft.com/en-us/connectors/<connector-name>/` and read the Class row.
- Any price: Microsoft's own pricing pages. Not an article or a video.
