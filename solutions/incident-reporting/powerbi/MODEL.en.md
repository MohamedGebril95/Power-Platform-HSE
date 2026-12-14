# The Power BI report

The report is not "every number we could compute". It is four pages, each answering a question a manager actually asks:

| Page | Question | For |
|---|---|---|
| 1. Overview | Where do we stand? | Site manager and leadership |
| 2. Reporting quality | Are people actually reporting? | HSE officer |
| 3. Corrective actions | Do we close what we say we will? | Site manager and action owners |
| 4. Detail | What exactly happened in this one? | Anyone following a specific case |

> **Status of the report:** model and measures are written and reviewed, but **never built or published to real Power BI**. The DAX comes from the official DAX reference and has not been executed against a model with data, so expect corrections on first use. Links are in [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md).

## A ready starter kit (PBIP project)

If you want to open a working report before you build one, there is a starter kit in [`starter/`](starter/README.en.md): a complete Power BI project (report plus model) with four pages, 19 visuals and 27 measures, and a sample dataset embedded in the model so no external file is needed.

The report definition passes Microsoft's PBIR validator with zero errors and the model loads in Microsoft's modelling engine, **but neither has been opened in Power BI Desktop or rendered**, and no measure has ever been evaluated. The kit says that in its first paragraph, and says what you will see on first open (empty tables until one Refresh).

## Requirements

- **Power BI Desktop**: free to download and install, Windows only.
- **TDS endpoint** must be enabled in the environment, otherwise the Dataverse connector does not work at all. Microsoft's documentation states this plainly. The setting lives in Power Platform admin center, Settings, Feature.
- **Licence:** Desktop is free to build. Publishing and sharing need **Power BI Pro** (or PPU, or Premium capacity). A free account can build reports for itself and cannot share them. That comes from Microsoft's own documentation and it is not a small detail.
- **Proxy:** the same documentation warns that most proxy servers do not handle the TDS protocol, and that port 1433 or 5558 must be open. On a corporate proxy, that is the first wall you hit.

## Connecting

1. Power BI Desktop, **Get data**, **Dataverse**, Connect.
2. Sign in with the same account you use for Power Apps.
3. Pick the environment and select the six tables.
4. Choose **Import**, not DirectQuery. Import is the documented recommendation and is far faster at this size.
5. After loading, **rename the queries in Power Query** to the schema names: `hse_incident`, `hse_correctiveaction`, `hse_exposurehours`, `hse_site`, `hse_team`, `hse_personinvolved`. Two minutes of work, and then every measure in `measures.dax` pastes in as written.

## Relationships

| From | To | Type |
|---|---|---|
| `hse_incident[hse_site]` | `hse_site[hse_siteid]` | Many to one |
| `hse_correctiveaction[hse_incident]` | `hse_incident[hse_incidentid]` | Many to one |
| `hse_personinvolved[hse_incident]` | `hse_incident[hse_incidentid]` | Many to one |
| `hse_exposurehours[hse_site]` | `hse_site[hse_siteid]` | Many to one |
| `Date[Date]` | `hse_incident[hse_occurredon]` | One to many (mark as Active) |

A lookup arrives in Power BI as a **text GUID**, which is what the relationship uses. If the two sides are different types, change both to text in Power Query.

**About dates:** the active relationship is on the occurrence date. If you want one slicer driving both reports and actions, add a second, inactive relationship to `hse_correctiveaction[hse_duedate]` and use `USERELATIONSHIP` in a variant measure. That is an advanced step, and the report works without it.

## Two calculated columns first

- `AgeBucket` on `hse_correctiveaction` (in `measures.dax`).
- `ReportMonth` on `hse_incident` (in `measures.dax`).

## Measures

All of them are in [`measures.dax`](measures.dax) with comments. The six that matter:

| Measure | Answers |
|---|---|
| `LTIFR` | Lost time injury frequency per million hours |
| `TRIR` | Recordable incident rate per 200,000 hours |
| `Days since last lost time injury` | Days without a lost time injury |
| `Near miss ratio` | Near misses per incident: a reporting indicator, not a safety indicator |
| `Overdue actions` | Actions past their due date |
| `Closed on time share` | Share of actions closed by their due date |

**An honesty point:** the multiplier in an injury rate is a convention, not a law. LTIFR here is per **million** hours; TRIR is per **200,000** hours (the OSHA convention). Use whichever your regulator or client asks for, and **write the multiplier on the report**. A rate without its multiplier is a number, not an indicator.

**A second point:** more reports is not bad news. If that number rises while the near-miss ratio improves, people have started reporting. The report keeps "reporting" and "injuries" apart so nobody confuses the two.

## Pages

### 1. Overview
- Four KPI cards: `LTIFR`, `TRIR`, `Days since last lost time injury`, `Overdue actions`.
- Line chart: `Total reports` over `Date[Month]`, last 12 months.
- Clustered bar: `Incidents` and `Near misses` by `hse_incident[hse_category]`.
- Small card: `Repeat categories`.

### 2. Reporting quality
- Stacked column: `hse_type` by month.
- Bar: `Total reports` per site (`hse_site[hse_name]`).
- Line: `Reports per 200k hours` by month.
- Table: last 10 reports (number, title, site, severity, status) with a status icon.
- Card: `Investigations without a root cause`.

### 3. Corrective actions
- Bar: `Open actions` by `hse_ownername`.
- Column: `AgeBucket` by `hse_ownername` (aging distribution).
- Cards: `Overdue actions`, `Overdue share`, `Closed on time share`, `Avg days to close`.
- Table: every open action, with conditional formatting on the due date.

### 4. Detail
- Drill-through on `hse_incident[hse_number]`: all report fields plus the related actions and people.
- A side panel for investigation notes and root cause.

## Refresh and publish

- **Refresh:** Import mode needs a scheduled refresh. Pro allows **8 per day**. For safety reports, one refresh in the morning is enough; the app itself shows live status.
- **Publish:** publish to a workspace. Readers need Pro or PPU unless the content sits on Premium or Fabric capacity.
- **Row-level security:** if a site manager must not see other sites, add an RLS role on `hse_site[hse_name]`. That needs Pro and ships with the model. It is not built here and is listed as a gap.

## Verified and unverified

| Item | Status |
|---|---|
| TDS endpoint is required | Documented by Microsoft |
| Sharing needs Pro | Documented by Microsoft |
| Connector steps | Documented by Microsoft |
| How a choice column arrives in Power BI (label or number) | **Unverified**, check the Navigator |
| How Yes/No arrives (boolean or text) | **Unverified**, if text use `= "Yes"` |
| The DAX itself | Written from the DAX reference, **not executed** |
| Model performance at large volumes | Unverified; the solution targets thousands of rows |
