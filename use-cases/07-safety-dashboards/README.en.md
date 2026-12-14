# 07 — Safety dashboards

[العربية](README.md) | [English](README.en.md)

## The real problem

The monthly report takes two days in Excel, comes out with different numbers from the site's own report, and nobody trusts either. The fix is not a prettier dashboard; it is **one definition** and one calculation.

## The shape of the build

| Layer | What it does | Component |
|---|---|---|
| Data | Every record in Dataverse (incidents, inspections, actions, training) | The tables in `../../templates/dataverse-schema/` |
| Model | A date table, a site table, an hours-worked table | `DimDate`, `hse_site`, hours table |
| Measures | Every metric defined once, in one place | `../../templates/powerbi/hse-measures.dax` |
| Front end | Two pages: management and site | Power BI Desktop |
| Sharing | Publish the report to the team | Power BI Service (needs a Pro licence) |

## Leading and lagging indicators

| Type | Metric | Why |
|---|---|---|
| **Leading** | Near misses per 100 workers | Measures reporting culture before an injury happens |
| Leading | On-time inspection completion | Measures daily discipline |
| Leading | Average action closure time | Measures response speed |
| Leading | Training / competency completion | Measures readiness |
| **Lagging** | TRIR | Recordable case rate |
| Lagging | LTIFR | Lost-time injury rate |
| Lagging | Days without a lost-time injury | A communication metric, not a statistical one |
| Lagging | Severity rate (days lost) | Measures how bad the events were |

**A dashboard with only lagging indicators is a news page, not a management tool.** Leading indicators are the ones that give you room to act.

## Definitions: write them before calculating

| Metric | Formula | The definition you must agree |
|---|---|---|
| TRIR | (recordable cases × 200,000) ÷ hours worked | What counts as recordable? (The common OSHA definition: death, days away, restricted work or transfer, medical treatment beyond first aid, loss of consciousness, significant injury diagnosed by a physician) |
| LTIFR | (lost-time injuries × 1,000,000) ÷ hours worked | Does "lost time" mean a full day away or more? |
| Severity rate | (days lost × 200,000) ÷ hours worked | Calendar days or working days? |
| Action closure rate | Closed ÷ due actions | Counted from the closure date or the verification date? |

**200,000** = 100 workers × 40 hours × 50 weeks. Some organisations use **1,000,000** for LTIFR. What matters is that it is constant across all your reports, and written down.

## The critical logic

1. **Hours worked must come from a source.** Divide by an estimate and the whole metric is an estimate.
2. **Never report a company number without splitting by site.** The company average hides the dangerous site.
3. **Open cases are not final.** An incident's classification can change after investigation; the report must show its last refresh date.
4. **Days without an injury is communication, not performance.** Four hundred days can mean safety or can mean nobody reports.

## Open-source pieces

- **`pbi-tools` (AGPL-3.0):** store the report as text files, so it has history and versions.
- **`DaxStudio` (Ms-RL):** when the dashboard gets slow, this tells you why.
- **`TabularEditor` version 2 (MIT):** manage measures in bulk. Version 3 is paid.
- **`microsoft/powerbi-desktop-samples` (MIT):** official design patterns.
- **`microsoft/PowerPlatform-DataverseClient-Python` (MIT):** when you need the data out for external analysis.

## What needs a licence

- Power BI Desktop: **free**.
- Sharing the report: **Power BI Pro** ($14/user/month) or Premium Per User ($24), verified 14 December 2026.
- The data itself: Dataverse within the Power Apps licence.

## Where to start

1. Pick four metrics only: TRIR, LTIFR, overdue actions, near-miss ratio.
2. Write each definition on one page and get it approved.
3. Build the site page first, then the management page.
