# Power Platform for Health, Safety and Environment

[العربية](README.md) | [English](README.en.md)

Open-source tooling and ready-to-use templates around **Microsoft Power Platform** (Power Apps, Power Automate, Power BI, Copilot Studio), and how to apply them to **health, safety and environment (HSE)** work: incident and near-miss reporting, inspections and audits, risk assessment and JSA, permit to work, corrective actions, training and competency records, and safety dashboards.

## Who this is for

- **A safety officer, site supervisor or HSE engineer** whose work still lives in Excel and paper, who wants a system that runs on Power Platform.
- **Anyone asked to build an incident, inspection or permit system** on Power Platform, who needs to start from a schema and templates rather than a blank page.
- **A complete beginner** in both fields, who wants to see what a build actually looks like before opening a tool.

## What you get

- **Seven HSE scenarios** in detail: what the Power Platform build looks like, which tables it needs, which open-source pieces help.
- **A Dataverse schema for 16 tables** as CSV, ready to start from.
- **Templates**: Power Fx formulas, Power Automate expressions, DAX measures and a Power BI theme, GitHub Actions and Azure Pipelines files, and inspection, permit and JSA checklists.
- **A table of the open-source tools** around the platform, with their licences and last update.
- **An explicit list of what costs money**, so you do not plan on something you assume is free.

## Start from a complete solution

If you want something that works end to end rather than scattered templates, there is a complete solution in [`solutions/incident-reporting/`](solutions/incident-reporting/README.md): 6 Dataverse tables, an eight-screen canvas app, 4 Power Automate flows, a Power BI report with its measures, and a beginner build guide in both languages. Every technical claim in it is linked to Microsoft's documentation in [`reference/VERIFICATION.md`](solutions/incident-reporting/reference/VERIFICATION.md).

## How to use it (3 steps)

1. **Get a free trial account.** The free path today is the **30-day Power Apps trial**: it gives you Dataverse, premium connectors and Power Automate. (A Developer Plan account used to provision a developer environment automatically; that **stopped on 15 November 2026**, and existing unmanaged environments are suspended from 15 December 2026. Details in [`solutions/incident-reporting/guides/ENVIRONMENT-AND-COSTS-EN.md`](solutions/incident-reporting/guides/ENVIRONMENT-AND-COSTS-EN.md).)
2. **Read the scenario closest to your work** in `use-cases/`, and look at the table list it needs.
3. **Start from `templates/`:** the schema first, then the app, then the automation, then the dashboard.

If GitHub or Power Platform are new to you, start with [`docs/BEGINNER-GUIDE-EN.md`](docs/BEGINNER-GUIDE-EN.md).

> ### Read this before using any template
>
> **The templates here (Power Fx, DAX, Power Automate and the pipeline files) are written and reviewed line by line, but they have never been run against a real Power Platform environment.** Treat them as a starting point to test yourself in a trial environment, not as production-ready code.
>
> If you try a template on a real environment, whether it worked or not, open an issue and say what happened. That is the most useful contribution to this repository right now.

Every link, licence and last-update date was checked on **14 December 2026** directly against the GitHub API.

**Naming convention:** every Arabic document has an English copy beside it. In `docs/` the names are `NAME-AR.md` and `NAME-EN.md`; elsewhere they are `NAME.md` and `NAME.en.md`. Language-neutral files (`.csv`, `.fx`, `.json`, `.yml`, `.dax`) need only one copy.

**Licence:** what is written here is under the [MIT licence](LICENSE), and every external tool keeps the licence listed beside it. Contributions are welcome; the steps are in [`CONTRIBUTING.en.md`](CONTRIBUTING.en.md).

---

## The truth about licensing (read this first)

**Power Platform itself is not open source.** It is a commercial Microsoft platform, and serious use needs a paid licence. What is open source is the tooling, libraries and templates around it. This repository separates the three categories plainly, and nothing paid is described as free.

| Category | What it means | Examples here |
|---|---|---|
| **Open source** | Code under a recognised licence (MIT / GPL / AGPL / Ms-RL); you can read and change it | `powerplatform-actions` (MIT), `XrmToolBox` (GPL-3.0), `pbi-tools` (AGPL-3.0) |
| **Free but closed source** | You use it at no cost, the code is not available | Power Platform Developer Plan, Power Platform CLI (pac), Power BI Desktop |
| **Paid** | Needs a licence, subscription or credits | Power Apps Premium, Power Automate Premium, Power BI Pro, Copilot Studio, the ISO 45001 standard |

Prices change. These were verified on **14 December 2026** on Microsoft's own pages:

- **Power Apps Premium**: $20 per user per month, paid yearly. There is a $12 rate when you buy at least 2,000 seats.
- **Power Apps per app**: Microsoft stopped selling this SKU to new customers from **2 January 2026** in some purchasing channels. Older articles that call it the cheap option are out of date.
- **Power BI Pro**: $14 per user per month. **Power BI Premium Per User**: $24. A free account exists but cannot share reports.
- **Power Automate Premium**: this is what unlocks premium connectors. Process licences cover automation that runs without a user.
- **Copilot Studio**: runs on Copilot Credits consumed as the agent is used.

Full detail and the official links are in [`docs/LICENSING-EN.md`](docs/LICENSING-EN.md).

### Connectors: not all of them are free

This is the detail that derails HSE projects halfway. Each connector's documentation states whether it is Standard or Premium. Verified here:

| Connector | Class | Why it matters for HSE |
|---|---|---|
| Approvals | **Standard** | Permit-to-work and corrective-action approvals |
| SharePoint | **Standard** | Incident and inspection attachments |
| Microsoft Forms | **Standard** | Intake forms for reports |
| Planner | **Standard** | Tracking corrective tasks |
| **SQL Server** | **Premium** | When your data or reporting sits in an existing SQL database |
| **Dataverse** | covered by a Power Apps Premium licence | The core database of the solution |

Rule of thumb: before you promise a stakeholder a build, open the connector page under `learn.microsoft.com/en-us/connectors/` and check whether it says Standard or Premium.

---

## What is in this repository

| Folder | Contents |
|---|---|
| `tooling/` | Open-source tools grouped by discipline: ALM and pipelines, apps and Dataverse, Power BI, Copilot Studio, XrmToolBox |
| `use-cases/` | Seven real HSE scenarios: what a Power Platform build looks like, which tables it needs, which open-source pieces help |
| `templates/` | Starting points to try in a test environment: Dataverse schema (CSV), Power Fx formulas, Power Automate expressions, a Power BI theme and DAX measures, ALM files, inspection checklists |
| `solutions/` | A **complete solution** for one scenario end to end: incident and near-miss reporting, with tables, an app, flows, a dashboard and a build guide |
| `docs/` | A beginner guide from zero, and a detailed licensing explainer |
| `resources/` | Free data sources and community resources, plus the paid list |

---

## The general shape of any HSE solution on Power Platform

Whatever the scenario, the build has five layers. Understand these five and you can build anything in this field:

1. **Data (Dataverse):** tables for incidents, inspections, hazards, permits, actions, training. This is the foundation; get it right and the rest is easy.
2. **Front end (Power Apps):** a mobile app the supervisor uses on site (photo, location, note) and a model-driven app for the office to track and analyse.
3. **Automation (Power Automate):** immediate notification when a serious incident is logged, approval on a permit, reminders for actions coming due, escalation when an action slips.
4. **Reporting (Power BI):** a dashboard for recordable injuries, overdue actions, inspection closure rate, days without a lost-time injury.
5. **Assistant (Copilot Studio, optional and paid):** an agent that answers a worker's safety question or walks them through reporting.

---

## Quick table of every tool

All verified on GitHub on 14 December 2026. Stars are the count at verification; "last update" is the last push.

| Tool | Licence | ★ | Last update | What it does |
|---|---|---|---|---|
| [microsoft/powerplatform-actions](https://github.com/microsoft/powerplatform-actions) | MIT | 310 | 2026-12-10 | GitHub Actions to export and import solutions (ALM) |
| [microsoft/powerplatform-build-tools](https://github.com/microsoft/powerplatform-build-tools) | MIT | 314 | 2026-12-14 | The same for Azure DevOps |
| [microsoft/powerplatform-vscode](https://github.com/microsoft/powerplatform-vscode) | MIT | 282 | 2026-12-11 | VS Code extension for solutions and the pac CLI |
| [microsoft/powerplatform-cli-wrapper](https://github.com/microsoft/powerplatform-cli-wrapper) | MIT | 30 | 2026-12-13 | Node.js wrapper around pac CLI for scripts |
| [microsoft/Power-Fx](https://github.com/microsoft/Power-Fx) | MIT | 3362 | 2026-12-11 | The Power Fx language engine itself, open source |
| [microsoft/PowerApps-Tooling](https://github.com/microsoft/PowerApps-Tooling) | MIT | 451 | 2026-11-30 | Unpack and repack `.msapp` files |
| [microsoft/PowerPlatformConnectors](https://github.com/microsoft/PowerPlatformConnectors) | MIT | 1310 | 2026-12-11 | Connector definitions, the basis for custom connectors |
| [microsoft/PowerApps-Samples](https://github.com/microsoft/PowerApps-Samples) | MIT | 2014 | 2026-10-29 | Official samples, including PCF and Dataverse |
| [microsoft/PowerPlatform-DataverseClient-Python](https://github.com/microsoft/PowerPlatform-DataverseClient-Python) | MIT | 64 | 2026-12-12 | Official Python SDK for Dataverse (data migration and analysis) |
| [microsoft/PowerPlatform-DataverseServiceClient](https://github.com/microsoft/PowerPlatform-DataverseServiceClient) | MIT | 316 | 2025-06-12 | .NET SDK for Dataverse |
| [microsoft/PowerPlatform-DataverseModelBuilder](https://github.com/microsoft/PowerPlatform-DataverseModelBuilder) | MIT | 24 | 2025-12-31 | Generate classes from a Dataverse schema |
| [microsoft/power-platform-playwright-samples](https://github.com/microsoft/power-platform-playwright-samples) | MIT | 47 | 2026-10-28 | Automated UI testing with Playwright |
| [microsoft/CopilotStudioSamples](https://github.com/microsoft/CopilotStudioSamples) | MIT | 811 | 2026-12-12 | Copilot Studio samples |
| [microsoft/powercat-creator-kit](https://github.com/microsoft/powercat-creator-kit) | MIT | 408 | 2025-03-10 | Ready-made canvas app design components |
| [microsoft/Power-CAT-Tools](https://github.com/microsoft/Power-CAT-Tools) | MIT | 111 | 2025-11-06 | Tools from Microsoft's Power CAT team |
| [pnp/powerplatform-samples](https://github.com/pnp/powerplatform-samples) | MIT | 462 | 2026-11-14 | Community sample gallery (PnP) |
| [microsoft/coe-starter-kit](https://github.com/microsoft/coe-starter-kit) | MIT | 947 | 2026-05-15 | Governance and environment admin toolkit (archived) |
| [WaelHamze/xrm-ci-framework](https://github.com/WaelHamze/xrm-ci-framework) | MIT | 194 | 2026-01-11 | Older build-and-deploy automation |
| [MscrmTools/XrmToolBox](https://github.com/MscrmTools/XrmToolBox) | GPL-3.0 | 657 | 2026-09-30 | Dataverse admin toolbox (Windows) |
| [MscrmTools.PCF-Controls](https://github.com/MscrmTools/MscrmTools.PCF-Controls) | GPL-3.0 | 102 | 2026-04-30 | Community PCF controls |
| [MsCrmTools.WebResourcesManager](https://github.com/MscrmTools/MsCrmTools.WebResourcesManager) | GPL-3.0 | 16 | 2026-09-11 | Manage web resources in a solution |
| [MsCrmTools.Translator](https://github.com/MscrmTools/MsCrmTools.Translator) | GPL-3.0 | 9 | 2025-08-27 | Translate table and column labels (Arabic/English) |
| [MscrmTools.SolutionLayersExplorer](https://github.com/MscrmTools/MscrmTools.SolutionLayersExplorer) | GPL-3.0 | 4 | 2026-11-13 | See who changed what in a solution |
| [MscrmTools.FlowsConnectionReferenceReplacer](https://github.com/MscrmTools/MscrmTools.FlowsConnectionReferenceReplacer) | GPL-3.0 | 3 | 2025-07-04 | Swap connection references between environments |
| [MsCrmTools.MetadataDocumentGenerator](https://github.com/MscrmTools/MsCrmTools.MetadataDocumentGenerator) | GPL-3.0 | 10 | 2025-12-11 | Generate schema documentation |
| [MscrmTools.FetchXmlTester](https://github.com/MscrmTools/MscrmTools.FetchXmlTester) | GPL-3.0 | 3 | 2025-03-28 | Test FetchXML queries |
| [pbi-tools/pbi-tools](https://github.com/pbi-tools/pbi-tools) | AGPL-3.0 | 459 | 2026-01-30 | Put Power BI reports under source control as text files |
| [TabularEditor/TabularEditor](https://github.com/TabularEditor/TabularEditor) | MIT | 1133 | 2026-09-11 | Edit Power BI models (version 2 is free) |
| [DaxStudio/DaxStudio](https://github.com/DaxStudio/DaxStudio) | Ms-RL | 847 | 2026-12-14 | Write and profile DAX queries |
| [microsoft/powerbi-desktop-samples](https://github.com/microsoft/powerbi-desktop-samples) | MIT | 2289 | 2026-12-01 | Official Power BI sample files |
| [microsoft/PowerBI-visuals-tools](https://github.com/microsoft/PowerBI-visuals-tools) | MIT | 451 | 2026-12-04 | Build a custom Power BI visual |
| [microsoft/fabric-samples](https://github.com/microsoft/fabric-samples) | MIT | 658 | 2026-12-07 | Microsoft Fabric samples |
| [microsoft/PowerPlatformAdvocates](https://github.com/microsoft/PowerPlatformAdvocates) | MIT | 201 | 2026-02-24 | Official workshops and labs |
| [MicrosoftDocs/power-platform](https://github.com/MicrosoftDocs/power-platform) | CC-BY-4.0 | 530 | 2026-12-12 | The source of Microsoft's documentation (open text) |

---

## What is left out, and why (honestly)

| Project | Why it is not here |
|---|---|
| Power Apps Test Engine | Microsoft now points to **Power Platform Playwright samples** instead; the Test Engine documentation page currently redirects to the deprecations page. |
| `microsoft/Templates-for-Power-Platform` | Archived (last update 2026-01-13). |
| `microsoft/powerplatform-acceleration` | Archived (2024-01-18). |
| `MscrmTools/PluginRegistration` | No licence file in the repository, so it cannot be called open source. |
| Commercial HSE apps on AppSource | Most are **paid or licence-gated**; they cannot be presented as free. |
| The ISO 45001 standard | The standard itself is **paid** (CHF 196 on ISO's site). You can build on its principles, but the text is not free. |

---

## Important notes

- **Safety data is personal data.** An injury record carries a name, and possibly a medical diagnosis. Do not put real data in this repository or in a shared trial environment, and follow your country's data protection law (in Egypt, Personal Data Protection Law 151 of 2020).
- **Define a metric before you calculate it.** TRIR and LTIFR depend on hours worked and on what counts as a recordable case. If definitions differ between sites, the numbers are not comparable. Write the definition down, in your system and in this repository.
- **Versions move.** Everything here was verified on 14 December 2026. Check the link yourself before you build a decision on it.
- **No keys or passwords anywhere in this repository.** The `.gitignore` blocks them, and no credential appears in any file.

---

## Quick questions

**I am a complete beginner. Where do I start?**
[`docs/BEGINNER-GUIDE-EN.md`](docs/BEGINNER-GUIDE-EN.md), then `use-cases/01-incident-near-miss/`.

**Can I do all of this for free?**
For learning and testing, yes, on a free Developer Plan account. For production with a team, no: you need licences. The limits are in `docs/LICENSING-EN.md`.

**Do these open-source tools replace a licence?**
No. `powerplatform-actions` and XrmToolBox make you faster and cleaner, but the platform itself still needs a licence.

**Can I use the templates at work?**
The templates written here (schema, Power Fx, DAX measures, checklists) are under the [MIT licence](LICENSE): use them, change them and redistribute them, keeping the copyright notice. External tools keep their own licences, listed beside each one; GPL-3.0 and AGPL-3.0 carry conditions if you redistribute modifications.

---

## Contributing

This repository is open to anyone with a correction, a new scenario, or a better translation. None of it requires programming, and the full steps are in [`CONTRIBUTING.en.md`](CONTRIBUTING.en.md). The most useful contribution right now: try a template on a real environment and say what happened.

Licence: [MIT](LICENSE).
