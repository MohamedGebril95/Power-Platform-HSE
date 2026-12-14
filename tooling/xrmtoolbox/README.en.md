# XrmToolBox: a toolbox for Dataverse administration

[العربية](README.md) | [English](README.en.md)

**What it is:** a Windows application bundling dozens of tools (plugins) for managing Dataverse: inspect the schema, document tables, move components between environments, find out who changed what. **It is not a Microsoft product**; it is an open-source community project.

**Why it matters for HSE:** once a solution grows (15 tables, 40 columns, 5 apps) the questions become: what changed, who changed it, which relationships are broken. These tools answer them.

---

## The main application

### MscrmTools/XrmToolBox — GPL-3.0 — 657★ — last update 2026-09-30
https://github.com/MscrmTools/XrmToolBox

- Windows only (.NET).
- Connects to your environment with your account, so it works with your permissions. **Do not use an admin account against production unless you must.**
- GPL-3.0: internal use is unrestricted; distributing a modified version carries conditions.

**Install:** download from the project's official site, run it, add a connection to your environment.

---

## Selected plugins (all verified on GitHub on 14 December 2026)

| Plugin | Licence | ★ | Last update | What it does for HSE work |
|---|---|---|---|---|
| [MsCrmTools.MetadataDocumentGenerator](https://github.com/MscrmTools/MsCrmTools.MetadataDocumentGenerator) | GPL-3.0 | 10 | 2025-12-11 | Generates documentation for every table and column. **Do this first** before any review or handover |
| [MsCrmTools.WebResourcesManager](https://github.com/MscrmTools/MsCrmTools.WebResourcesManager) | GPL-3.0 | 16 | 2026-09-11 | Manage web resources (JS, images, HTML) inside a solution |
| [MsCrmTools.Translator](https://github.com/MscrmTools/MsCrmTools.Translator) | GPL-3.0 | 9 | 2025-08-27 | Translate table and column labels (Arabic/English) and export them to Excel. **Essential for an Arabic UI** |
| [MscrmTools.SolutionLayersExplorer](https://github.com/MscrmTools/MscrmTools.SolutionLayersExplorer) | GPL-3.0 | 4 | 2026-11-13 | See who changed what in a solution, and the layers of change |
| [MscrmTools.FlowsConnectionReferenceReplacer](https://github.com/MscrmTools/MscrmTools.FlowsConnectionReferenceReplacer) | GPL-3.0 | 3 | 2025-07-04 | Swap connection references between environments after a deployment (a recurring ALM problem) |
| [MscrmTools.FetchXmlTester](https://github.com/MscrmTools/MscrmTools.FetchXmlTester) | GPL-3.0 | 3 | 2025-03-28 | Test FetchXML queries before putting them in a report or code |
| [MscrmTools.PCF-Controls](https://github.com/MscrmTools/MscrmTools.PCF-Controls) | GPL-3.0 | 102 | 2026-04-30 | Community PCF controls (not an XrmToolBox plugin, but the same family) |

---

## Honestly: the limits

- **Not Microsoft.** Quality varies by plugin. Try it in a test environment before production.
- **Some plugins have no licence file.** `MscrmTools/PluginRegistration`, for example, has no LICENSE, so it cannot be treated as open source. Do not put unknown-licence tools in a formal workflow.
- **Windows only.** No macOS or Linux build.
- **It works on real data.** Any plugin that modifies data (record migration, for example) must be tried on a copy first.
