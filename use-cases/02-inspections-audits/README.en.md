# 02 — Inspections and audits

[العربية](README.md) | [English](README.en.md)

## The real problem

Checklists live on paper or in Excel. The same finding recurs at three sites and nobody notices, and a finding marked "closed" has no evidence that it was actually fixed.

## The shape of the build

| Layer | What it does | Component |
|---|---|---|
| Data | The inspection as one record, each finding as its own linked record | `hse_inspection` + `hse_finding` |
| Front end | The supervisor walks the checklist item by item and photographs the finding | Canvas app (checklist screen + finding screen) |
| Front end | The monthly inspection plan: who inspects what, and when | Model-driven app with a calendar view |
| Automation | Every "non-compliant" finding creates a corrective action | Cloud flow |
| Reporting | Closure rate, repeat findings, overdue inspections | Power BI |

**The detail that decides the project:** a finding must be a **separate record** with a status, a due date and an owner, not a line inside the inspection. As a line, you cannot track it.

## Tables and fields

| Table | Key fields |
|---|---|
| `hse_inspection` | Type (daily/weekly/monthly/audit), site, inspector, date, status, overall result |
| `hse_finding` | Item, result (compliant / non-compliant / not applicable), severity, photo, specific location, parent `hse_inspection` |
| `hse_action` | Created automatically from a non-compliant finding |

## The critical logic

1. **"Not applicable" is not "compliant".** Mix them and your compliance percentage becomes fiction.
2. **Repeat findings:** count the same item at the same site within six months. It is the most useful inspection metric and most systems do not calculate it.
3. **A photo is mandatory for "non-compliant".** Without one, a finding is an opinion.
4. **A missed inspection must show as missed,** not quietly roll over.

## Open-source pieces

- **`MscrmTools/MsCrmTools.MetadataDocumentGenerator` (GPL-3.0):** document the inspection tables as the team grows.
- **`microsoft/powercat-creator-kit` (MIT):** design components that keep a mobile checklist readable (large buttons, clear colours).
- **`pbi-tools` (AGPL-3.0):** the monthly compliance report changes every month; keep its versions.
- **`microsoft/PowerPlatform-DataverseClient-Python` (MIT):** move old inspection items out of Excel.

## What needs a licence

- App users: Power Apps Premium.
- SharePoint for attachments: Standard (no extra licence), or store images in Dataverse when volume is small.
- The dashboard: Power BI Pro to share.

## Where to start

1. `hse_inspection` and `hse_finding` with the minimum fields.
2. One checklist (scaffolding, for example) from `../../templates/checklists/` as the items.
3. One flow: non-compliant finding → corrective action.
