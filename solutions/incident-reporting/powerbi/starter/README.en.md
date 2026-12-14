# Power BI starter kit

A real Power BI project you can open, refresh and look at, instead of instructions to build one. Four report pages, 19 visuals, 27 measures, 6 tables, and a synthetic dataset embedded in the model so nothing external is needed.

**Status in one line:** the report definition passes Microsoft's own PBIR validator with zero errors and zero warnings, the model loads in Microsoft's own modelling engine, and **neither has ever been opened in Power BI Desktop or published to the service**. Read [What is verified](#what-is-verified-and-what-is-not) before you trust a number on a page.

## Open it in five minutes

1. Windows machine with Power BI Desktop installed (free download from Microsoft).
2. Copy this whole folder somewhere local. Desktop dislikes network paths.
3. Open `HSE-Incident-Reporting/HSE-Incident-Reporting.pbip` (double-click, or File, Open in Desktop).
4. **The visuals are empty on first open. Press Refresh once** (Home, Refresh). The model ships as a definition, not a cached copy of the data, so the tables fill only when the M partitions run. This is expected, not a fault.
5. If Desktop asks where the semantic model is, keep the `HSE-Incident-Reporting.SemanticModel` folder beside the report folder: the report points at it by relative path.

If a visual looks empty after Refresh, click a card first; the report opens on the Overview page which is driven by measures.

## What is inside

```text
starter/
├── HSE-Incident-Reporting/
│   ├── HSE-Incident-Reporting.pbip                     project file
│   ├── HSE-Incident-Reporting.Report/                  PBIR report definition
│   │   └── definition/pages/<page>/visuals/<id>/visual.json
│   └── HSE-Incident-Reporting.SemanticModel/           TMDL semantic model
│       └── definition/{database.tmdl, model.tmdl, relationships.tmdl, tables/*.tmdl}
├── data/                                               the sample rows, as CSV
├── validate-report.json                                the PBIR validator output
├── validate-model-roundtrip.json                       the model load check
├── README.md                                           Arabic
└── README.en.md                                        this file
```

The CSVs in `data/` are the same rows that are embedded in the model partitions. They are there so you can see the data, edit it and re-embed it, or load it your own way.

## The model

| Table | Rows | What it is |
|---|---|---|
| `hse_incident` | 30 | One row per report: type, severity, hazard category, site, dates, lost time |
| `hse_correctiveaction` | 24 | Actions with owner, due date, status, completion and verification dates |
| `hse_personinvolved` | 14 | One row per affected person |
| `hse_site` | 3 | Site dimension |
| `hse_exposurehours` | 18 | Hours worked per site per month, June to November 2026 |
| `Date` | 730 | Date table, 2026-01-01 to 2027-12-31, marked as the date table |

Five relationships: incident to site, action to incident, person to incident, hours to site, and Date to the incident occurrence date.

27 measures, including the ones the pages use: `Total reports`, `Incidents`, `Near misses`, `Near miss ratio`, `LTIFR`, `TRIR`, `Lost time cases`, `Recordable cases`, `Hours worked`, `Reports per 200k hours`, `Days since last lost time injury`, `Open actions`, `Overdue actions`, `Overdue share`, `Actions awaiting verification`, `Actions due in next 14 days`, `Closed on time share`, `Avg days to close`, `Median days to close`, `Reports with an action`, `Share of reports with an action`, `Repeat categories`, `Investigations without a root cause`, and `Sample data label` (the visible reminder on page one).

Two calculated columns: `AgeBucket` on actions (aging buckets) and `ReportMonth` on incidents.

**The multipliers are conventions, not laws.** `LTIFR` here is per 1,000,000 hours and `TRIR` is per 200,000 hours (the OSHA convention). Use whichever your regulator or client asks for, and say which one you used.

## The pages

| Page | Visuals |
|---|---|
| Overview (sample data) | The sample-data label, four KPI cards (reports, LTIFR, TRIR, overdue actions), reports per month, reports by hazard category, incidents and near misses per month |
| Reporting quality | Reports by site, report type per month, a report list |
| Corrective actions | Four KPI cards (open, overdue, closed on time, average days to close), open actions by owner, aging by owner, an action list |
| Incident detail | One table with the fields an investigator reads |

## What is verified, and what is not

Verified, with the evidence files in this folder:

- **Report definition**: `powerbi-report-author validate` (Microsoft's `@microsoft/powerbi-report-authoring-cli`, public preview, MIT) returns `succeeded`, 0 errors, 0 warnings. That covers the published PBIR JSON schemas, object IDs, formatting encodings and layout bounds. See `validate-report.json`.
- **Model definition**: the TMDL folder was loaded by Microsoft's Power BI Authoring MCP server (`@microsoft/powerbi-modeling-mcp` 1.0.1) through `ConnectFolder`, and it reported 6 tables, 27 measures, 5 relationships. The model in this folder is what that engine serialized, so it is Microsoft's own TMDL output, not hand-written TMDL. See `validate-model-roundtrip.json`.
- **Field references**: all 46 field projections across the 19 visuals resolve to a column or measure that exists in the TMDL. A generator script checks this; it caught one real error during the build (a chart series pointing at the wrong table).

Not verified, stated plainly:

- **Nothing has been rendered.** No Power BI Desktop, no service. Microsoft's own authoring guidance pairs schema validation with screenshot review of every page; that step is **blocked** here because there is no Desktop or service host to render in. Layout, overlap, label clipping and colour are therefore unverified. Expect to move something.
- **No measure has ever been evaluated.** DAX queries are not supported on offline model connections (the server says so explicitly), so the numbers on the pages have never been computed. A measure may still need a fix on first refresh.
- **No refresh has been run**, so the M partitions are unproven. If a table comes back empty after Refresh, that is where to look.
- **The data is synthetic.** Every row is generated. It is internally consistent: every action points at a report number that exists, every report points at a site code that exists, every site has exposure hours for each month with reports. It is still not a real site and must not be read as one.

## If it does not open

| Symptom | Cause | Fix |
|---|---|---|
| Visuals empty after opening | No cached data in a PBIP | Press Refresh once |
| "We couldn't find the semantic model" | The model folder was moved or renamed | Keep `.Report` and `.SemanticModel` siblings, and check `definition.pbir` `byPath` |
| A table is empty after Refresh | M partition problem | Open Transform data, check the table's query |
| A measure shows an error | DAX not evaluated before shipping | Fix the measure in the model view; the definitions are in `measures.dax` at the level above |
| Desktop refuses the project | Desktop too old for PBIR 4.0 | Update Power BI Desktop |

## Where this fits

This kit is a demo of the report design, not a replacement for the real thing. The real path is `../MODEL.md`: connect Power BI to the Dataverse tables from the solution and rebuild the same pages against live data. The measures are the same; only the source changes.
