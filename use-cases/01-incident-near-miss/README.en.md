# 01 — Incidents and near misses

[العربية](README.md) | [English](README.en.md)

## The real problem

Reports arrive on WhatsApp, get mentioned verbally to a supervisor, or are written on paper at month end. The numbers end up wrong, and a preventable incident repeats because nobody recorded it. Near misses are the worst case: they happen and nobody writes them down.

## The shape of the build

| Layer | What it does | Component |
|---|---|---|
| Data | One record per report, whatever its type | `hse_incident` table |
| Front end | Report from a phone in under a minute: type, description, photo, location | A single-screen canvas app |
| Front end | Tracking, investigation, final classification | A model-driven app |
| Automation | Immediate alert for a serious incident, 24-hour investigation reminder | A cloud flow |
| Reporting | Incident rate, near-miss ratio, open incidents | Power BI |

**Why one table, not two?** A near miss is the same event without an injury. Split them and every report needs a union, and the near-miss ratio (a genuinely useful leading indicator) becomes hard to produce. The difference belongs in a type column.

## The fields you must not skip

From `../../templates/dataverse-schema/columns.csv`:

| Field | Why it matters |
|---|---|
| `hse_type` (choice) | near miss / first aid / medical treatment / restricted work / lost time / fatality / property damage / environmental release |
| `hse_occurredon` | When it happened, **not** when it was reported. The gap is itself a metric |
| `hse_reportedon` | Report date (calculated) |
| `hse_site` | The site, so analysis is possible |
| `hse_person` | The person affected, where there is one |
| `hse_severity` (choice) | Potential severity, not only the outcome |
| `hse_recordable` (yes/no) | Does it count as recordable under your definition? **That is a documented human decision** |
| `hse_dayslost` | Days away, for LTIFR |
| `hse_immediaterootcause` | The immediate cause, in one short text field |
| `hse_investigationrequired` | Does it need a formal investigation? |
| `hse_status` (choice) | New / under investigation / closed / rejected (with a reason) |

## The critical logic

1. **Classification is not the app's decision, and not a bot's.** The app suggests; a named person approves. Record who approved and when.
2. **A serious incident takes a different path:** immediate alert plus a mandatory investigation. Write the rule down (fatality, lost-time injury, or anything reportable to the authority).
3. **A rejected report needs a written reason.** A "reject" button with no reason will be used to make reports disappear.
4. **Near-miss reporting needs encouragement, not blame.** If the first screen asks "who is responsible?", nobody reports. Ask about the task, the site and the cause; leave responsibility to the investigation.

## Open-source pieces that help

- **`microsoft/PowerPlatform-DataverseClient-Python` (MIT):** if your incident history sits in Excel, this moves it into Dataverse in an orderly way instead of retyping.
- **`MscrmTools/MsCrmTools.MetadataDocumentGenerator` (GPL-3.0):** document the schema before any review or handover.
- **`microsoft/power-platform-playwright-samples` (MIT):** if you encode a classification rule, test it automatically.
- **`pbi-tools` (AGPL-3.0):** once the incident report becomes an official reference, keep its versions.

## What needs a licence

- Every user who reports or opens the app: Power Apps Premium.
- Email/Teams notifications through Standard connectors: no extra licence.
- Sharing the dashboard: Power BI Pro.

## Where to start

1. The `hse_incident` table with the essentials only (type, date, site, description, photo).
2. One mobile screen plus a confirmation screen.
3. One flow: when type = serious, send the alert.
4. After two weeks of real use, add investigation and classification.
