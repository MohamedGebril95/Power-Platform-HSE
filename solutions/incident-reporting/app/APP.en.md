# The app

One **canvas** app, designed for mobile, with eight screens. It is one app rather than two because the worker who reports and the supervisor who triages open the same app, and screens appear according to role. One app means one build to maintain and one thing for a user to learn.

> **Status of the app:** screens and formulas are written and reviewed, but **never built or run in real Power Apps**. Every function used is in Microsoft's Power Fx reference (links in [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md)), but no formula has been compiled by the studio. Expect to fix a few name or type errors on first paste.

## Screens

| Screen | Who sees it | What it does |
|---|---|---|
| `scrHome` | Everyone | Navigation and personal counters |
| `scrReport` | Everyone | The report form: what, where, when, photos, coordinates |
| `scrThanks` | Everyone | Confirmation with the report number |
| `scrMyReports` | Everyone | Reports this user submitted, with status |
| `scrDetail` | Everyone | One report plus its corrective actions |
| `scrTriage` | Supervisor / HSE officer / Manager | The new-report queue: classify, open an investigation, create actions |
| `scrMyActions` | Everyone | Actions assigned to this user |
| `scrActionEdit` | Everyone | Work the action: status, notes, evidence |

```mermaid
flowchart LR
    H[scrHome] --> R[scrReport] --> T[scrThanks] --> H
    H --> M[scrMyReports] --> D[scrDetail] --> M
    H --> Q[scrTriage]
    H --> A[scrMyActions] --> E[scrActionEdit] --> A
```

## Control naming

Every control has a prefix, and the files in [`powerfx/`](powerfx/) use these names literally:

| Prefix | Type | Example |
|---|---|---|
| `scr` | Screen | `scrTriage` |
| `frm` | Form | `frmReport` |
| `gal` | Gallery | `galMyReports` |
| `cmb` | ComboBox | `cmbSite` |
| `lbl` | Label | `lblRowStatus` |
| `shp` | Shape (status badge background) | `shpRowStatus` |
| `btn` | Button | `btnSave` |
| `txt` | Text input | `txtDescription` |
| `dtp` | Date picker | `dtpActionDue` |
| `dc` | Data card inside a form | `dcOccurredOn` |
| `gv` | Global variable | `gvUserEmail` |

Rename a control and you must rename it in the formulas that use it. That is why the build guide gives these names step by step.

## Roles

Role comes from the `hse_team` table, matched on `User().Email` (code in `powerfx/01-app-onstart.fx`). Anyone not in the table is a **Reporter**: they can report, and they cannot see the triage screen.

**Important:** hiding a screen is not security. The real control is Dataverse security roles: one role with read and write on `hse_incident` and `hse_correctiveaction` for ordinary users, another for supervisors with wider update and delete. A hidden screen makes the experience cleaner; it stops nobody. Role steps are in [`../guides/BUILD-GUIDE-EN.md`](../guides/BUILD-GUIDE-EN.md).

## Photos: the limit that shapes the design

The **Attachments control** is what uploads files into a Dataverse File column. Microsoft's documentation states two things that change the design:

1. **Upload and delete only work inside a form.** Outside a form the control renders disabled. That is why `scrReport` is a form and not a `Patch`.
2. **On Power Apps Mobile you add one file at a time.** On a browser you can select several files and drag them in.

The same documentation says uploading and viewing attachments is not supported when canvas apps run inside Microsoft Teams on Android or iOS. If your users open the app from Teams on a phone, know that before you promise photo capture.

Links are in [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md). Capturing straight from the camera inside the app, rather than picking from the photo library, is **not in this version**; the plausible route (patching a camera image into the File column) is **unverified** and is not written here as if it worked.

## Location

`Enable(Location)` in `scrReport.OnVisible`, `Disable(Location)` in `OnHidden`. Coordinates land in `hse_latitude` and `hse_longitude`. The device may ask permission, and there may be no fix inside a steel building; the report still submits either way. Microsoft's Location signal documentation warns that continuous updates drain the battery, which is why it is switched off the moment the screen closes.

## Delegation, in plain terms

Dataverse returns the first 500 rows by default (raise it in Settings, General, Data row limit; the documented maximum is 10,000). When a filter is not delegable the app filters only those rows and warns you. In this solution:

- Filtering on `hse_reporteremail`, `hse_owneremail` (text), `hse_status.Value` (choice) and `hse_reportedon` (date) is delegable in normal use.
- Filtering through a lookup (`hse_incident.hse_incidentid`) is what raises the warning on some tenants, and `powerfx/05-scrDetail.fx` carries two variants.
- The home-screen counters use `CountRows(Filter(...))`. Past the delegation limit that number is short. The right fix at scale is an aggregate query in Power Automate or Power BI, not a counter in the app.

## Arabic and direction

Microsoft's documentation **does not document** a global right-to-left switch for canvas apps; what exists is community forum threads. So:

- Every string the user reads is Arabic.
- Layout is placed by hand (buttons on the right, `Align.Right` on labels).
- Stored values are English (explained in [`../data/SCHEMA.md`](../data/SCHEMA.md)).

The result reads as Arabic but is **not mirrored** like a native Arabic app. If you have documented information about RTL support, open an Issue.

## Usability on site

- Buttons at least 60 px tall: the reporter may be wearing gloves.
- Four required fields only: title, description, site, type. Every extra required field lowers the number of reports.
- No required reporter name field and no "reporting a colleague" checkbox. The point of the system is that people report, not that they hesitate.
- Does a report submit without a network? **No.** This version has no offline support (no `SaveData`/`LoadData`). That is a known gap, listed as one.

## Built and not built

| Item | Status |
|---|---|
| Screens, forms, navigation | Written, not verified by running |
| Power Fx formulas | Written from the official function reference, not compiled in the studio |
| Photo upload | Built on a documented constraint (form, one file at a time on mobile) |
| GPS coordinates | From the documented Location signal |
| Offline use | Not supported |
| Direct camera capture | Not included; the plausible route is unverified |
| Full RTL support | Not documented by Microsoft; layout is manual |
