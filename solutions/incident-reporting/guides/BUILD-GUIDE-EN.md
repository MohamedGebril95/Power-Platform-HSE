# Build guide, from nothing

This guide walks you from an empty browser tab to a working incident system: tables, a mobile app, four flows, and a dashboard. It is written for a complete beginner, and it is written as written: no "find the such-and-such button somewhere".

**Before anything else, read [`ENVIRONMENT-AND-COSTS-EN.md`](ENVIRONMENT-AND-COSTS-EN.md).** Its summary in two lines: the free developer environment is no longer created for you as of November 2026, and the free path today is the **30-day Power Apps trial**.

> ### Read this before you start
>
> **Nothing in this solution has been run on a real Power Platform environment.** Tables, formulas, flows and measures are written and reviewed line by line and grounded in Microsoft's documentation, but nobody has built this end to end on a tenant. That means:
>
> - Formulas may need a name or type correction on first paste. The guide tells you what to do.
> - The steps themselves (button names, menu order) are checked against the documentation, not verified by execution.
> - **What is documented and what is not is recorded one item at a time in [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md).**
>
> If you build it and something is wrong, open an Issue. That is the most useful thing you can give this repository right now.

## What you are building

Five layers, each one useful on its own and each one feeding the next:

1. **Data (Dataverse):** 6 tables.
2. **Screen (Power Apps):** one canvas app, eight screens.
3. **Automation (Power Automate):** 4 flows.
4. **Analysis (Power BI):** a model, measures, four pages.
5. **Sharing (security roles):** who sees what.

## Time

| Session | What you do | Time |
|---|---|---|
| 0 | Read the package and understand the shape | 30 min |
| 1 | Environment, tables, choices | 90 min |
| 2 | The app | 2 hours |
| 3 | The four flows | 75 min |
| 4 | The Power BI report | 1 hour |
| 5 | Sharing and the final test | 45 min |

About **7 hours**, across 3 or 4 sittings. Do not try to do it in one day; by the end of the first sitting you will have forgotten half the details.

## What you need

- A Windows machine (Power BI Desktop is Windows only).
- A work or school email. If you do not have one, the signup screen creates a free Microsoft Entra account.
- A phone if you want to try the app the way a worker will (optional, but it saves time).
- **No** card and no licence for sessions 1 to 5.

---

# Session 1: environment and tables

## 1.1 Create the environment

1. Open `https://powerapps.com` and select **Try free** (or **Start free**).
2. Enter your work email and finish the signup. If your email is not a work address it offers to create a free Entra account: do that.
3. Once in, the **environment picker** is top right. Select your trial environment.
4. **Confirm you are in the right environment at every later step.** If you create tables and cannot find them, in nine cases out of ten you are in another environment.

> **Licence note:** if you see a message that the trial has ended or the account has no licence, go back to the environment and cost file. Do not keep clicking around.

## 1.2 Create a solution and a publisher

A solution is the box everything goes into. Without it you cannot export or move your work.

1. Left nav: **Solutions**, then **New solution**.
2. **Display name:** `HSE Incident Reporting`
3. **Name:** `HSEIncidentReporting`
4. **Publisher:** select **New publisher** and fill in:
   - **Display name:** `HSE`
   - **Name:** `HSE`
   - **Prefix:** `hse` (this is the most important field on the page: every table and column will start with `hse_`. Change it and every formula in the package breaks)
5. **Version:** `1.0.0.0`
6. **Save**, then **Create**.
7. Open the solution and select **Set as preferred solution**, so everything you make from now on lands inside it.

## 1.3 Create the global choices

Before the tables, because the tables use them. Inside the solution: **New**, **More**, **Choice**.

| Choice name | Values |
|---|---|
| `hse_role` | Reporter, Supervisor, HSE officer, Manager |
| `hse_incidenttype` | Incident, Near miss, Unsafe act, Unsafe condition |
| `hse_severity` | Near miss, First aid, Medical treatment, Lost time, Permanent or fatal |
| `hse_hazardcategory` | Struck by or against, Caught in or between, Fall from height, Slip trip or fall same level, Manual handling, Chemical exposure, Electrical, Hot work or fire, Confined space, Lifting operations, Vehicle or mobile plant, Pressure release, Ergonomic, Environment or housekeeping, Other |
| `hse_incidentstatus` | New, Triage, Investigating, Actions open, Awaiting verification, Closed, Rejected |
| `hse_rootcause` | Not determined, Human behaviour, Equipment or material, Procedure or method, Environment or conditions, Management system |
| `hse_personrole` | Employee, Contractor, Visitor, Driver, Other |
| `hse_bodypart` | Head, Eye, Face, Hand or finger, Arm, Torso, Back, Leg, Foot, Multiple, Not applicable |
| `hse_injurytype` | No injury, Cut or laceration, Bruise or contusion, Sprain or strain, Fracture, Burn, Chemical exposure, Amputation, Other |
| `hse_treatment` | None, First aid, Medical treatment, Hospital, Lost time |
| `hse_actiontype` | Engineering control, Administrative control, PPE, Training, Procedure or document, Inspection or audit, Other |
| `hse_priority` | Low, Medium, High, Critical |
| `hse_actionstatus` | Open, In progress, Completed, Verified closed, Reopened, Cancelled |

**Do not reorder the values once you have data.** The order is the integer that gets stored, and reordering mixes up old rows.

## 1.4 Create the tables

Order matters: `hse_site` first, because everything else looks up to it.

### Table 1: `hse_site`

Inside the solution: **New**, **Table**, **Table**.

1. **Display name:** `Site`
2. **Plural name:** `Sites`
3. **Primary column display name:** `hse_name`
4. Under **Properties** (or Advanced), the **schema name** must be `hse_site`. Fix it if not.
5. **Save**, then **Columns**, **New column**:

| Column | Type | Required | Note |
|---|---|---|---|
| `hse_code` | Text, single line, max 20 | Yes | Site code |
| `hse_city` | Text, 100 | No | City |
| `hse_manageremail` | Text, format Email | No | Used by the escalation flow |
| `hse_isactive` | Yes/No, default Yes | Yes | Deactivate, never delete |

### Table 2: `hse_team`

**Display name:** `Team member`, **Plural:** `Team members`, **Primary column:** `hse_name`, **Schema:** `hse_team`.

| Column | Type | Required |
|---|---|---|
| `hse_email` | Text, format Email | Yes |
| `hse_role` | Choice, **Use existing choice**, `hse_role` | Yes |
| `hse_site` | Lookup, related table `hse_site` | No |
| `hse_isactive` | Yes/No, default Yes | Yes |

### Table 3: `hse_incident` (the main table)

**Display name:** `Incident or near miss`, **Plural:** `Incidents`, **Primary column:** `hse_title` (Text 200), **Schema:** `hse_incident`.

| Column | Type | Required | Note |
|---|---|---|---|
| `hse_number` | **Autonumber** | Yes | Format `INC-{DATETIMEUTC:yyyy}-{SEQNUM:4}`, seed `1000` |
| `hse_type` | Choice, `hse_incidenttype` | Yes | |
| `hse_severity` | Choice, `hse_severity` | Yes | |
| `hse_category` | Choice, `hse_hazardcategory` | Yes | |
| `hse_occurredon` | Date and Time, format Date and time | Yes | When it happened |
| `hse_site` | Lookup, `hse_site` | Yes | |
| `hse_area` | Text, 100 | No | |
| `hse_description` | Multiline, 4000 | Yes | |
| `hse_immediateaction` | Multiline, 2000 | No | |
| `hse_personsaffected` | Whole number, default 0 | No | |
| `hse_losttime` | Yes/No, default No | No | |
| `hse_dayslost` | Whole number, default 0 | No | |
| `hse_isrecordable` | Yes/No, default No | No | |
| `hse_reporteremail` | Text, format Email | Yes | |
| `hse_reportername` | Text, 100 | No | |
| `hse_reporterphone` | Text, format Phone | No | |
| `hse_reportedon` | Date and Time | Yes | |
| `hse_status` | Choice, `hse_incidentstatus` | Yes | Default `New` |
| `hse_triagedbyemail` | Text, Email | No | |
| `hse_triagedon` | Date and Time | No | |
| `hse_investigationduedate` | Date Only | No | |
| `hse_rootcause` | Choice, `hse_rootcause` | No | Default `Not determined` |
| `hse_rootcausenotes` | Multiline, 4000 | No | |
| `hse_closedon` | Date and Time | No | |
| `hse_latitude` | Decimal, 5 places | No | |
| `hse_longitude` | Decimal, 5 places | No | |
| `hse_photos` | **File**, max 5 MB | No | File, not Image; the reason is in `../data/SCHEMA.md` |

### Table 4: `hse_personinvolved`

**Display:** `Person involved`, **Plural:** `People involved`, **Primary:** `hse_name` (100), **Schema:** `hse_personinvolved`.

| Column | Type | Required |
|---|---|---|
| `hse_incident` | Lookup, `hse_incident` | Yes |
| `hse_personname` | Text, 100 | No |
| `hse_role` | Choice, `hse_personrole` | No |
| `hse_bodypart` | Choice, `hse_bodypart` | No |
| `hse_injurytype` | Choice, `hse_injurytype` | No |
| `hse_treatment` | Choice, `hse_treatment` | No |
| `hse_dayslost` | Whole number | No |
| `hse_returntowork` | Date Only | No |

### Table 5: `hse_correctiveaction`

**Display:** `Corrective action`, **Plural:** `Corrective actions`, **Primary:** `hse_title` (200), **Schema:** `hse_correctiveaction`.

| Column | Type | Required |
|---|---|---|
| `hse_incident` | Lookup, `hse_incident` | Yes |
| `hse_actiontype` | Choice, `hse_actiontype` | Yes |
| `hse_priority` | Choice, `hse_priority` | Yes |
| `hse_owneremail` | Text, Email | Yes |
| `hse_ownername` | Text, 100 | No |
| `hse_duedate` | Date Only | Yes |
| `hse_status` | Choice, `hse_actionstatus` | Yes |
| `hse_completedon` | Date and Time | No |
| `hse_completionnotes` | Multiline, 2000 | No |
| `hse_evidence` | File, 5 MB | No |
| `hse_verifiedbyemail` | Text, Email | No |
| `hse_verifiedon` | Date and Time | No |
| `hse_verificationnotes` | Multiline, 2000 | No |
| `hse_lastremindedon` | Date and Time | No |

### Table 6: `hse_exposurehours`

**Display:** `Exposure hours`, **Plural:** `Exposure hours`, **Primary:** `hse_name` (100), **Schema:** `hse_exposurehours`.

| Column | Type | Required |
|---|---|---|
| `hse_site` | Lookup, `hse_site` | Yes |
| `hse_month` | Date Only | Yes |
| `hse_hoursworked` | Whole number | Yes |
| `hse_contractorhours` | Whole number | No |
| `hse_headcount` | Whole number | No |

## 1.5 Relationships

The lookups **are** the relationships. Nothing extra to build. Just open **Relationships** on each table and confirm every lookup points at the right table.

## 1.6 Starting data

Skip import for now. **The reliable path is typing it in.**

1. `hse_site`: 3 sites (name, code, city, manager email).
2. `hse_team`: you, a colleague, a manager. **Your own email must be there with role `Supervisor`**, or you will not see the triage screen while testing.
3. `hse_exposurehours`: one row per site for last month. Without them the dashboard shows a blank `LTIFR`, which is correct behaviour, not a bug.

`../data/sample/` has CSVs with matching columns if you want to import. **Import needs manual lookup mapping** in the wizard, which is where beginners get stuck, and it is not verified here.

## 1.7 End-of-session test

- [ ] Six tables exist inside the solution, all with the `hse_` prefix.
- [ ] Every global choice exists in the solution and is bound to its column.
- [ ] At least 3 sites and 3 team members.
- [ ] Your email is in `hse_team` as `Supervisor`.

---

# Session 2: the app

## 2.1 Create the app

1. Inside the solution: **New**, **App**, **Canvas app**, Format **Phone**, Create.
2. Name it `HSE Field` and save.
3. Left: **Data**, **Add data**, then `hse_incidents`, `hse_correctiveactions`, `hse_sites`, `hse_team`. (Those plural names are what Power Apps uses.)
4. **Settings**, **General**, **Data row limit** = 2000. (The documented default is 500 and the maximum is 10,000; 2000 is a practical choice.)

## 2.2 Screens

Create screens with exactly these names (Add, New screen, Blank):

`scrHome`, `scrReport`, `scrThanks`, `scrMyReports`, `scrDetail`, `scrTriage`, `scrMyActions`, `scrActionEdit`.

Rename in the component tree on the left (double-click the screen name).

## 2.3 Paste the formulas

The files are in [`../app/powerfx/`](../app/powerfx/), one per screen, each line written as **control.property = formula**.

How to paste:

1. Select the control (say `btnSave`).
2. In the properties pane on the right, find the property (`OnSelect`).
3. In the formula bar at the top, paste the formula.
4. **If it turns red**, put the cursor on the underlined word and read the message. Most errors are a missing control name (you have not created it yet) or a wrong column name.

Start with `01-app-onstart.fx` (in `App`, `OnStart`), then `scrHome`, then `scrReport`, and so on in order.

## 2.4 The form: the important part

`frmReport` on `scrReport`:

1. Insert, **Edit form**, name it `frmReport`.
2. **DataSource** = `hse_incidents`, **DefaultMode** = `FormMode.New`, **Item** = `Defaults(hse_incidents)`.
3. In **Fields** on the right, add: `hse_title`, `hse_type`, `hse_severity`, `hse_category`, `hse_site`, `hse_area`, `hse_occurredon`, `hse_description`, `hse_immediateaction`, `hse_personsaffected`, `hse_losttime`, `hse_dayslost`, `hse_photos`.
4. `hse_photos` produces an **Attachments control** automatically. **Leave it inside the form**, because upload does not work outside one.
5. Hidden fields (`hse_reporteremail`, `hse_reportername`, `hse_reportedon`, `hse_status`, `hse_latitude`, `hse_longitude`): add them as cards, set **Visible = false** on the card itself, and set their values as the file describes.
6. Change each card's label to your language (for example `hse_title` becomes "Report title").

## 2.5 Try it

1. **Preview** (F5) and submit a complete `Near miss` report.
2. Confirm the row exists in `hse_incident` in Dataverse, that `hse_number` was generated, and that `hse_status` is `New`.
3. Submit a report with no title: the button should be disabled or a message should appear.
4. On a phone: install **Power Apps** from the store, sign in with the same account, open the app. Try a photo from the camera. On mobile it is one file at a time, which is documented behaviour, not a bug.

## 2.6 End-of-session test

- [ ] A report submits from the app and appears in Dataverse.
- [ ] A photo uploads and can be removed (inside the form).
- [ ] `scrTriage` is visible to you (because you are a `Supervisor` in `hse_team`).
- [ ] `scrTriage` is not visible to someone who is not in the table.

---

# Session 3: the flows

Full detail is in [`../flows/FLOWS.md`](../flows/FLOWS.md). Here is the order and the testing.

1. At `make.powerautomate.com`, **check the environment** top right.
2. **Create**, **Automated cloud flow**, name it `HSE - New report notification`, pick the trigger **When a row is added, modified or deleted** (Dataverse), Create.
3. Follow the steps for flow 1 in the flows file.
4. Test it: submit a `Lost time` report from the app and watch **Run history**. If it did not run, confirm the flow is **On** and lives in the same environment as the data.
5. Repeat for flows 2, 3 and 4.

**Important:** these flows have **no error handling**. If a flow fails, it stays failed until someone looks. Fine while learning, not fine in production.

---

# Session 4: the Power BI report

Detail is in [`../powerbi/MODEL.md`](../powerbi/MODEL.md). Order:

1. In the Power Platform admin center: **Settings**, **Feature**, enable **TDS endpoint** for the environment. Without it the connector does not work.
2. Install **Power BI Desktop** (free) and sign in with the same account.
3. **Get data**, **Dataverse**, pick the environment and the six tables, **Import**.
4. In Power Query, rename the queries to the schema names (`hse_incident` and so on).
5. Relationships, then the `Date` table, then the two calculated columns, then the measures from `measures.dax`.
6. Build the four pages.
7. **Save the file** (`.pbix`). Publishing to a workspace needs **Pro**, and that is where most people stop.

**With too little data the numbers will be zero or blank.** That is not an error. Enter 10 reports from the app and two months of exposure hours, and the numbers become meaningful.

---

# Session 5: sharing

## 5.1 Dataverse security roles

1. Power Platform admin center, the environment, **Settings**, **Users + permissions**, **Security roles**.
2. Copy **Basic User** and call it `HSE Reporter`. Give it: read/create/write on `hse_incident`, read/write on `hse_correctiveaction`, read on `hse_site` and `hse_team`, read on `hse_exposurehours`.
3. Copy it again and call it `HSE Supervisor`. Add: delete on `hse_incident`, write on `hse_personinvolved`.

**Why this matters:** hiding a screen is not security. A user with table privileges reaches the data another way.

## 5.2 Share the app

1. Open the app in Power Apps, **Share**.
2. Add people, choosing the right role for each.
3. Send them the link.

## 5.3 Power BI

Sharing needs Pro. Without it the report stays on your machine, which is enough to learn and to show your work in a meeting.

---

# The final test

Work through this list in order. If it all passes, you have a working solution.

- [ ] 1. An ordinary worker submits a report from a phone in under a minute and gets the number by email.
- [ ] 2. A `Lost time` report reaches the site manager **and** the HSE officer.
- [ ] 3. The supervisor sees it in `scrTriage` and moves it to `Investigating`.
- [ ] 4. The supervisor creates a corrective action with an owner and a due date, and the owner gets the email.
- [ ] 5. The owner opens `scrMyActions`, uploads evidence, and moves the action to `Completed`.
- [ ] 6. The HSE officer gets an approval request; approving makes the action `Verified closed`.
- [ ] 7. Rejecting returns it to `Reopened` and the owner receives the reason.
- [ ] 8. When every action on a report is verified, the report becomes `Awaiting verification`.
- [ ] 9. The escalation flow finds an overdue action, notifies once, and does not notify again for 3 days.
- [ ] 10. The dashboard shows sensible `LTIFR` and `TRIR` once exposure hours exist.
- [ ] 11. `Days since last lost time injury` resets when you record a `Lost time` injury.
- [ ] 12. An ordinary worker cannot see other people's reports (test with a second account, not by hiding a screen).

---

# When something breaks

| Symptom | Likely cause | Fix |
|---|---|---|
| `hse_incidents` is unknown in a formula | Plural name differs from your guess | Check the Data pane; Power Apps uses the plural name |
| Yellow delegation warning | Filtering through a lookup | See the delegation section in `../app/APP.md` |
| Attachments control is disabled | It is outside a form | Put it inside `frmReport` |
| The flow does not start | Flow is Off, or in another environment | Check the environment top right in Power Automate |
| `Get a row by ID` fails | `_hse_site_value` is empty | The report was created without a site |
| A severity condition is never true | Comparing an integer to a label | Use the `coalesce` expression in the flows file |
| Power BI cannot authenticate | TDS endpoint is off | Enable it in the environment settings |
| Power BI shows odd table names | Queries not renamed yet | Rename them in Power Query |
| A worker sees other people's reports | Dataverse privileges | Fix the roles, not the screens |
| Approval email is not actionable | Guest user | They must approve in Power Automate (documented) |

---

# After this

This is a starting point, not a finished product. In order of value:

1. **Convert `hse_reporteremail` to a lookup** when you move to a model-driven app, to get "Assigned to me" for free.
2. **Add investigation escalation** using the same pattern as actions.
3. **Multi-photo capture straight from the camera.** The plausible route (patching a camera image into the File column) is **unverified**; test it in a throwaway environment.
4. **Offline use.** Important on remote sites, and it needs `SaveData`/`LoadData` and a different screen design.
5. **RLS in Power BI** if each site manager should see only their site.
6. **ALM:** export the solution, keep it in GitHub, and use the `powerplatform-actions` linked in this repository. The foundation is here.

---

# Sources

Every technical claim in this package is recorded in [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md) with its official link and the date it was checked. If this guide and the documentation disagree, the documentation wins, and please open an Issue.
