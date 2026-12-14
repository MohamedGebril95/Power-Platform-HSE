# Data model

The solution is built on **6 Dataverse tables**, all with the `hse_` prefix. There are deliberately few tables: each one exists because a specific daily job needs it, and none exists to make the diagram look complete.

> **Status of this schema:** written and reviewed line by line, but **never built or run against a real Power Platform environment**. The types and names come from Microsoft's own documentation (links in [`../../reference/VERIFICATION.md`](../../reference/VERIFICATION.md)), but the "create this table" steps in the guide have not been executed by anyone on a real tenant. If you build it and something is wrong, open an Issue.

## Relationships

```mermaid
erDiagram
    hse_site ||--o{ hse_incident : "site"
    hse_site ||--o{ hse_team : "team site"
    hse_site ||--o{ hse_exposurehours : "exposure hours"
    hse_incident ||--o{ hse_personinvolved : "people affected"
    hse_incident ||--o{ hse_correctiveaction : "actions"
```

`hse_team` stands apart from the report tables: it is a roles table, not part of a report's lifecycle.

## Design decisions, on purpose

This is the most important part of the file, because it explains the shape of the model. Every decision has a reason and a cost.

**1. The display name equals the database name.** The column you create as `hse_reportedon` shows up as `hse_reportedon` in Power Apps, Power Automate and Power BI. It looks plain in views, but every formula in this package pastes in exactly as written. If you name it "Reported on" you must write `'Reported on'` in quotes in Power Fx, which is the first thing that breaks copy-paste for a beginner. Cost: uglier views. Fix: put the plain-language label in each column's **Description** field, which surfaces as a tooltip.

**2. Email is stored as text, not as a lookup to the user table.** `hse_reporteremail` and `hse_owneremail` are text columns. Filtering on a lookup in a canvas app raises a delegation warning and makes every flow take an extra step to reach the email. Text filters cleanly and works in Power BI without another relationship. Cost: no built-in "assigned to me" view in model-driven apps, and an email change does not propagate. Upgrade path: swap to lookups plus an owner column, described at the end of the build guide.

**3. Photos live in a File column, not an Image column.** Dataverse allows one Image column per table, while a File column holds several files. Investigating an incident needs three or four photos from different angles. Cost: showing images inside the app takes an extra step, and upload has to go through a form (a technical reason explained in [`../app/APP.md`](../app/APP.md)).

**4. The exposure hours table exists.** Without it LTIFR is a number with no meaning. Anyone showing an injury rate without hours worked is fooling themselves.

**5. People are a separate table.** A report with two injured people is not one report with one person. The split also keeps personal data (full name) in a table that can carry tighter permissions than the report itself.

**6. Choices are global and their values are English.** Global so you edit a list once. English because those values become strings in DAX measures and Power Automate conditions, and if Arabic wording changes one day, every formula breaks. What people read in the app is Arabic; what gets stored is English. If you need Arabic labels for reporting, do it in the presentation layer, not in the data.

## Tables

### hse_site — Site

Every report belongs to a site. This table feeds the dropdowns, so adding a site never needs an app change.

| Column | Type | Required | Why it exists |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | Shown in the dropdown. This is the table's primary name column. |
| `hse_code` | Text 20 | Yes | Short code (for example ALX-01). Paper reports use it, so keeping it closes the gap with reality. |
| `hse_city` | Text 100 | No | City. Useful on the dashboard when sites span more than one governorate. |
| `hse_manageremail` | Text (Email) 200 | No | Site manager email. The escalation flow reads it, so nobody has to look a person up during an incident. |
| `hse_isactive` | Yes/No | Yes | Deactivate instead of deleting. Deleting breaks the old reports linked to it. |

### hse_team — Team member

A small table that says who does what at which site. The app uses it to decide who sees the triage screen; the flows use it to decide who gets mail.

| Column | Type | Required | Why it exists |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | Person's name. Primary column. |
| `hse_email` | Text (Email) 200 | Yes | The same email they sign in to Power Apps with. The app compares it to User().Email. |
| `hse_role` | Choice hse_role | Yes | Reporter / Supervisor / HSE officer / Manager. This decides which screens appear. |
| `hse_site` | Lookup -> hse_site | No | Their main site. Leave empty if they cover several. |
| `hse_isactive` | Yes/No | Yes | If someone leaves, deactivate them. Their email stays on the old reports. |

### hse_incident — Incident or near miss report

The heart of the solution. One row per report, from the moment a worker submits it until it is closed.

| Column | Type | Required | Why it exists |
|---|---|---|---|
| `hse_title` | Text 200 | Yes | One sentence describing what happened. Primary column, and what every list shows. |
| `hse_number` | Autonumber | Yes | The number people will quote. Suggested format: INC-{DATETIMEUTC:yyyy}-{SEQNUM:4}. |
| `hse_type` | Choice hse_incidenttype | Yes | Incident, near miss, unsafe act, or unsafe condition. This difference drives every metric. |
| `hse_severity` | Choice hse_severity | Yes | What actually happened, not what could have happened. |
| `hse_category` | Choice hse_hazardcategory | Yes | Hazard type. This is what lets you see the repeating pattern six months later. |
| `hse_occurredon` | Date and Time | Yes | When it happened, not when it was reported. |
| `hse_site` | Lookup -> hse_site | Yes | The site. |
| `hse_area` | Text 100 | No | Area or line inside the site (for example: packing line 2). |
| `hse_description` | Multiline 4000 | Yes | What happened, in detail. The most important field in the report. |
| `hse_immediateaction` | Multiline 2000 | No | What was done on the spot: first aid, isolation, stopping the machine. |
| `hse_personsaffected` | Whole number | No | How many people were affected. Zero is normal for a near miss. |
| `hse_losttime` | Yes/No | No | Did anyone lose a working day? This feeds the LTIFR calculation. |
| `hse_dayslost` | Whole number | No | Number of days lost. |
| `hse_isrecordable` | Yes/No | No | Does this count as a recordable case under your company's criteria? That is the owner's decision, not the system's. |
| `hse_reporteremail` | Text (Email) 200 | Yes | Email of whoever reported, filled automatically from the signed-in session. Stored as text rather than a lookup; the reason is in SCHEMA. |
| `hse_reportername` | Text 100 | No | The reporter's display name. |
| `hse_reporterphone` | Text (Phone) 30 | No | A number to call for clarification. Optional. |
| `hse_reportedon` | Date and Time | Yes | When it was submitted. Set by the app at save time. |
| `hse_status` | Choice hse_incidentstatus | Yes | Report status. Movement between these values is the supervisor's work made visible. |
| `hse_triagedbyemail` | Text (Email) 200 | No | Who triaged it. |
| `hse_triagedon` | Date and Time | No | When triage happened. |
| `hse_investigationduedate` | Date Only | No | Investigation deadline. The app defaults to +2 days; that is an operational choice you can change. |
| `hse_rootcause` | Choice hse_rootcause | No | Root cause after investigation. |
| `hse_rootcausenotes` | Multiline 4000 | No | Investigation detail and root cause reasoning. |
| `hse_closedon` | Date and Time | No | When it was closed. |
| `hse_latitude` | Decimal Number | No | Latitude from the reporter's phone, if they allow it. |
| `hse_longitude` | Decimal Number | No | Longitude. |
| `hse_photos` | File | No | Photos of the scene. A File column, not Image, because File holds more than one file, which is what an investigation needs. |

### hse_personinvolved — Person involved

One row per affected person. A report with three injured people is not one report with one person.

| Column | Type | Required | Why it exists |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | Short descriptive name (for example: electrician, shift B). Primary column. |
| `hse_incident` | Lookup -> hse_incident | Yes | The report this person belongs to. |
| `hse_personname` | Text 100 | No | Full name. This is personal data and needs different access than the rest of the table. |
| `hse_role` | Choice hse_personrole | No | Employee, contractor, visitor, driver. Contractors are usually missing from statistics; keep the field. |
| `hse_bodypart` | Choice hse_bodypart | No | Body part affected. |
| `hse_injurytype` | Choice hse_injurytype | No | Injury type. |
| `hse_treatment` | Choice hse_treatment | No | Treatment received. |
| `hse_dayslost` | Whole number | No | Days lost for this person specifically. |
| `hse_returntowork` | Date Only | No | Return-to-work date. |

### hse_correctiveaction — Corrective action

Every action has an owner, a due date and evidence. Without this table the system is a report archive, not a safety system.

| Column | Type | Required | Why it exists |
|---|---|---|---|
| `hse_title` | Text 200 | Yes | The action, in one sentence starting with a verb. Primary column. |
| `hse_incident` | Lookup -> hse_incident | Yes | The report this action came from. |
| `hse_actiontype` | Choice hse_actiontype | Yes | Engineering, administrative, PPE, training, procedure. The hierarchy of controls is not decoration. |
| `hse_priority` | Choice hse_priority | Yes | Low / Medium / High / Critical. |
| `hse_owneremail` | Text (Email) 200 | Yes | Who will do it. One person, not a department. |
| `hse_ownername` | Text 100 | No | Owner name for display in lists. |
| `hse_duedate` | Date Only | Yes | The agreed due date. |
| `hse_status` | Choice hse_actionstatus | Yes | Open / In progress / Completed / Verified closed / Reopened / Cancelled. |
| `hse_completedon` | Date and Time | No | When the owner said it was done. |
| `hse_completionnotes` | Multiline 2000 | No | What exactly was done. |
| `hse_evidence` | File | No | Evidence: a photo, a training record, an invoice. Without evidence an action is just words. |
| `hse_verifiedbyemail` | Text (Email) 200 | No | Who confirmed it was really done. |
| `hse_verifiedon` | Date and Time | No | When it was verified. |
| `hse_verificationnotes` | Multiline 2000 | No | Verification notes, or why it was rejected. |
| `hse_lastremindedon` | Date and Time | No | Last time the flow reminded the owner. Prevents five emails in one day. |

### hse_exposurehours — Monthly exposure hours

Without hours worked you cannot compute LTIFR or TRIR, and every rate is meaningless. One row per site per month.

| Column | Type | Required | Why it exists |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | Row description (for example: Alexandria - January 2026). Primary column. |
| `hse_site` | Lookup -> hse_site | Yes | The site. |
| `hse_month` | Date Only | Yes | First day of the month. |
| `hse_hoursworked` | Whole number | Yes | Actual hours worked by employees. |
| `hse_contractorhours` | Whole number | No | Contractor hours kept separate, so you can decide whether they count. |
| `hse_headcount` | Whole number | No | Average headcount. Useful for a reports-per-100-workers indicator. |

## Global choices

Create each of these once as a **global Choice** in the same solution, then point the columns at it. Values are listed in the suggested display order.

| Choice | Values |
|---|---|
| `hse_role` | Reporter / Supervisor / HSE officer / Manager |
| `hse_incidenttype` | Incident / Near miss / Unsafe act / Unsafe condition |
| `hse_severity` | Near miss / First aid / Medical treatment / Lost time / Permanent or fatal |
| `hse_hazardcategory` | Struck by or against / Caught in or between / Fall from height / Slip trip or fall same level / Manual handling / Chemical exposure / Electrical / Hot work or fire / Confined space / Lifting operations / Vehicle or mobile plant / Pressure release / Ergonomic / Environment or housekeeping / Other |
| `hse_incidentstatus` | New / Triage / Investigating / Actions open / Awaiting verification / Closed / Rejected |
| `hse_rootcause` | Not determined / Human behaviour / Equipment or material / Procedure or method / Environment or conditions / Management system |
| `hse_personrole` | Employee / Contractor / Visitor / Driver / Other |
| `hse_bodypart` | Head / Eye / Face / Hand or finger / Arm / Torso / Back / Leg / Foot / Multiple / Not applicable |
| `hse_injurytype` | No injury / Cut or laceration / Bruise or contusion / Sprain or strain / Fracture / Burn / Chemical exposure / Amputation / Other |
| `hse_treatment` | None / First aid / Medical treatment / Hospital / Lost time |
| `hse_actiontype` | Engineering control / Administrative control / PPE / Training / Procedure or document / Inspection or audit / Other |
| `hse_priority` | Low / Medium / High / Critical |
| `hse_actionstatus` | Open / In progress / Completed / Verified closed / Reopened / Cancelled |

**Important technical note:** the order of values determines the integer Dataverse stores for each value. Do not reorder values once you have real data, because reordering mixes up the old rows. That is why every Power Automate condition in this package compares the **label** (`Value`), not the integer.

## System columns you will see on every table

You do not create these, they appear in Power BI, and they show up in lists. Leave them alone:

| Column | What it means | Where you use it |
|---|---|---|
| `Created On` | When the row was created | Time-to-close maths and report ordering |
| `Modified On` | Last change | Finding reports that have gone quiet |
| `Owner` | Row owner (user or team) | If you later move to a model-driven app |
| `Status` / `Status Reason` | System state (active or inactive) | Not your `hse_status`. Confusing the two hides reports |
| `Row version` | Internal version number | Not needed here |

## Limits and size

- A developer environment gives **2 GB** of database and **750** flow runs a month, per Microsoft's documentation (link in VERIFICATION). Photos consume that 2 GB, so cap the file size on `hse_photos` (5 MB, for example) from day one.
- 750 runs a month is enough to learn: four flows over 50 reports is roughly 200 runs. It is not enough for a live site.
- This solution is not production-ready on a free environment, and the guide says so where it matters.

## Deliberately out of scope

So you do not expect something that is not here:

- **No permit-to-work, inspection or JSA tables.** Those are separate scenarios in this repository, each with its own model.
- **No SLA engine.** Investigations have a due date, but nothing escalates when that date passes (escalation exists for corrective actions only).
- **No translation of stored values.** Values are English, the app is Arabic.
- **No general attachments table.** Photos hang off the report and the action only.
- **No integration with payroll or medical insurance.** Injuries are recorded; claims data is not.
