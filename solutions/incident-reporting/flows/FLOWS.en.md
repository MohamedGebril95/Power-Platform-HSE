# Automation: four flows

The solution has four Power Automate flows, each solving one clear problem:

| Flow | Starts when | What it does |
|---|---|---|
| 1. New report notification | A report is created | Tells the supervisor and site manager, and confirms the number to the reporter |
| 2. Corrective action assignment | An action is created | Tells the owner and their due date, and flags high priority to HSE |
| 3. Daily overdue escalation | Every morning | Finds actions past their due date and escalates them in tiers |
| 4. Closure approval | An action moves to Completed | Requests approval, and on approval closes the action and moves the report |

> **Status of the flows:** written step by step from Microsoft's documentation, **never built or run on a real environment**. Action names and trigger parameters come from the official connector pages, but the expressions have not been executed. Your first run shows the real field names in your tenant, and that is normal.

## First, connector classes

These come from Microsoft's own connector pages and they decide what this costs:

| Connector | Class | What it means |
|---|---|---|
| Microsoft Dataverse | **Premium** | Needs a Power Apps or Power Automate Premium licence (a trial covers it) |
| Approvals | Standard | Works on any licence |
| Office 365 Outlook | Standard | Works on any licence |
| Microsoft Teams | Standard | Works on any licence |
| Planner | Standard | Works on any licence, but needs an existing plan and group |

So **every flow here uses Dataverse**, and therefore needs a paid licence or a trial. None of this runs on a plain Microsoft 365 account without Power Apps. Links are in [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md).

## One rule that separates a solution from a mess

Dataverse stores a choice value as an integer, and that integer is fixed by the order the values were created in. Compare against the integer in a condition and any reordering of values breaks the flow silently.

So every condition here compares the **label**. This expression is safe either way:

```
coalesce(triggerOutputs()?['body/hse_severity@OData.Community.Display.V1.FormattedValue'], string(triggerOutputs()?['body/hse_severity']))
```

It takes the formatted label when present and falls back to the raw value. Your first run history tells you which one your tenant returns, and then you can simplify if you like.

---

## Flow 1: New report notification

**Problem it solves:** a report that sits in a table with nobody looking is worse than no system, because it gives a false sense that someone is watching.

### Trigger

Dataverse action: **When a row is added, modified or deleted**.

| Parameter | Value |
|---|---|
| Change type | Added |
| Table name | hse_incidents |
| Scope | Organization |
| Filter rows | (leave empty) |

### Steps

1. **Compose** named `ReportSummary`: `concat(triggerOutputs()?['body/hse_number'], ' - ', triggerOutputs()?['body/hse_title'])`
2. **Get a row by ID** on `hse_sites`, Row ID: `triggerOutputs()?['body/_hse_site_value']`
   `_hse_site_value` is how the connector names a lookup field. If you cannot find it, pick the field from dynamic content instead of typing it.
3. **Compose** named `Severity`: the `coalesce` expression above.
4. **Condition**: `@or(equals(outputs('Severity'), 'Lost time'), equals(outputs('Severity'), 'Permanent or fatal'))`
   - **If yes (serious):**
     a. **Post message in a chat or channel** (Teams): Post as = Flow bot, Post in = Channel, pick the safety team and channel. Message: `ReportSummary` plus site and severity.
     b. **Send an email (V2)** (Outlook) to the site's `hse_manageremail` and the HSE officer address. Subject: `Serious incident: ` plus the summary.
   - **If no:**
     a. **Post message in a chat or channel** to the channel only, no email. Email is reserved for things that need an immediate response.
5. **Send an email (V2)** to the reporter at `triggerOutputs()?['body/hse_reporteremail']`: "Your report number is ... and the site supervisor has been told."
6. (Optional) **Update a row** on `hse_incidents` to move status to `Triage`. **This package deliberately does not**: status moves when a human opens the report, so that "Triage" means someone looked, not that a flow ran.

### Licence note
Dataverse is Premium; Teams and Outlook are Standard. The whole flow needs a paid Power Apps or Power Automate licence, or a trial.

### How to test it
Submit a `Near miss` report from the app: expect a Teams message and the confirmation email, and no escalation email. Then submit a `Lost time` report: expect the escalation email.

### What breaks
- `_hse_site_value` missing or empty: the Get a row step fails. Usually the report was created without a site.
- Messages do not arrive because the Flow bot is not in the team. That is a Teams setting, not a flow setting.

---

## Flow 2: Corrective action assignment

**Problem it solves:** an action written in a meeting that nobody knows landed on them.

### Trigger
**When a row is added, modified or deleted**: Change type = Added, Table = `hse_correctiveactions`, Scope = Organization.

### Steps
1. **Get a row by ID** on `hse_incidents` with `triggerOutputs()?['body/_hse_incident_value']`
2. **Get a row by ID** on `hse_sites` with `outputs('Get_a_row_by_ID')?['body/_hse_site_value']`
3. **Send an email (V2)** to `triggerOutputs()?['body/hse_owneremail']`:
   - Subject: `New corrective action: ` plus `triggerOutputs()?['body/hse_title']`
   - Body: the report, the site, the due date `formatDateTime(triggerOutputs()?['body/hse_duedate'], 'dd/MM/yyyy')`, and the priority.
4. **Condition** on priority: if `High` or `Critical`, **Send an email (V2)** to the site manager and HSE officer.
5. (Optional) **Create a task** (Planner): needs a Group Id and Plan Id, and Assigned User Ids takes a **user id**, not an email, so it needs an extra lookup step. This is the most likely place to get stuck, and it is listed as a gap.

### How to test it
From the triage screen, create an action owned by someone other than you: they should get the email.

---

## Flow 3: Daily overdue escalation

**Problem it solves:** an action that passed its due date and sits for a month with nobody noticing. This is the most important flow in the package, because it is what turns the system from an archive into follow-up.

### Trigger
**Recurrence**: every day at 07:00 in your time zone (Africa/Cairo).

### Steps
1. **List rows** on `hse_correctiveactions`:
   - Filter rows: `hse_duedate lt '@{formatDateTime(utcNow(),'yyyy-MM-dd')}'`
   - Top count: 5000
2. **Apply to each** over `value`:
   1. **Compose** `ActionStatus` with the `coalesce` expression (same idea as flow 1, on `hse_status`).
   2. **Condition**: status is **not** in (Completed, Verified closed, Cancelled) **and** (`hse_lastremindedon` is empty **or** older than 3 days).
      The second half is what stops five emails in one day if the flow runs more than once.
   3. **Send an email (V2)** to the owner: "Action ... is `div(sub(ticks(utcNow()), ticks(item()?['hse_duedate'])), 864000000000)` days overdue."
   4. **Condition**: overdue by more than 14 days, **Send an email (V2)** to the site manager.
   5. **Condition**: overdue by more than 30 days, email the HSE officer with **Escalation** in the subject.
   6. **Update a row** on `hse_correctiveactions`: `hse_lastremindedon` = `utcNow()`.

### Run budget
This flow runs once a day: 30 runs a month on its own, plus one run per overdue action. Forty overdue actions makes about 1200 runs a month, **more than the 750** a developer environment allows. Run it weekly while learning, or send one grouped email instead of one per action.

---

## Flow 4: Closure approval

**Problem it solves:** "done" is the owner's word, not evidence. An action closes when someone else looks at the evidence.

### Trigger
**When a row is added, modified or deleted**: Change type = Modified, Table = `hse_correctiveactions`, Scope = Organization, **Select columns** = `hse_status`.

Selecting that column reduces runs: the flow fires when the status changes (or appears in the payload), not on every note edit.

### Steps
1. **Compose** `ActionStatus` (the `coalesce` expression).
2. **Condition**: status equals `Completed`, otherwise **Terminate**.
3. **Get a row by ID** on `hse_incidents` with `triggerOutputs()?['body/_hse_incident_value']`
4. **List rows** on `hse_team`, then **Filter array** (Data Operation, Standard) where role equals `HSE officer`, then **Compose** `approver` = `first(outputs('Filter_array'))?['hse_email']`.
5. **Condition**: if `approver` is empty, fall back to the site's `hse_manageremail` and say so in the approval details. A flow that stops because nobody recorded an HSE officer is a flow that never runs.
6. **Start and wait for an approval**:
   - Approval type: **Approve/Reject - First to respond**
   - Assigned to: `approver`
   - Title: `Confirm closure of action: ` plus `triggerOutputs()?['body/hse_title']`
   - Details: report number, site, completion notes, and the evidence link.
7. **Condition** on `outputs('Start_and_wait_for_an_approval')?['body/outcome']` equals `Approve`:
   - **If approved:**
     a. **Update a row** on `hse_correctiveactions`: `hse_status` = `Verified closed`, `hse_verifiedbyemail` = `approver`, `hse_verifiedon` = `utcNow()`, `hse_verificationnotes` = `outputs('Start_and_wait_for_an_approval')?['body/comments']`
     b. **List rows** on `hse_correctiveactions` filtered by `_hse_incident_value eq '<id>'`
     c. **Filter array** to the still-open statuses
     d. **Condition**: if the count is 0, **Update a row** on the report to `hse_status` = `Awaiting verification`, and email the HSE officer that the report is ready to close.
   - **If rejected:**
     a. **Update a row**: `hse_status` = `Reopened`, notes = the rejection reason.
     b. **Send an email (V2)** to the owner with the reason. Without a reason a rejection is an insult, not a correction.

### A note on approvals
Microsoft's documentation says approval emails come from a standard account, and that guest users cannot act on an approval from email and must open Power Automate. If your team includes guests, know that up front.

---

## What these flows do not do

- **No advanced error handling.** No Scopes, no Try/Catch, no Terminate with codes. The default behaviour stands: the flow fails and the run history shows it. Acceptable while learning, not acceptable in production, and the guide says where the line is.
- **No smart retries.** Default retry settings.
- **No SMS.** The free connectors have no SMS, and the ones that do are paid.
- **No on-premises Exchange integration.** That needs a gateway and is a separate topic.
