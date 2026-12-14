# Power Automate expressions and filters for HSE flows

[العربية](expressions.md) | [English](expressions.en.md)

The expressions and filter strings that come up in almost every HSE flow. Copy an expression into the **Expression** tab of the dynamic content picker; do not retype it inside the field.

---

## 1. Dates and times

| Goal | Expression |
|---|---|
| Today as `yyyy-MM-dd` | `formatDateTime(utcNow(), 'yyyy-MM-dd')` |
| Now in Egypt local time | `convertFromUtc(utcNow(), 'Egypt Standard Time', 'dd/MM/yyyy HH:mm')` |
| Seven days from now | `addDays(utcNow(), 7)` |
| Sixty days from now | `addToTime(utcNow(), 60, 'Day')` |
| Days between occurrence and report | `div(sub(ticks(triggerOutputs()?['body/hse_reportedon']), ticks(triggerOutputs()?['body/hse_occurredon'])), 864000000000)` |
| First day of this month | `formatDateTime(startOfMonth(utcNow()), 'yyyy-MM-dd')` |

`'Egypt Standard Time'` is a Windows time zone name. Other countries use their own Windows name (`'GMT Standard Time'` for the UK, for example). `convertFromUtc` takes that form.

---

## 2. Conditions you will write often

| Rule | Expression |
|---|---|
| Incident is serious | `or(equals(triggerOutputs()?['body/hse_type'], 'fatality'), equals(triggerOutputs()?['body/hse_type'], 'lost_time'))` |
| Recordable flag is set | `equals(triggerOutputs()?['body/hse_recordable'], true)` |
| Report was late | `greater(int(div(sub(ticks(triggerOutputs()?['body/hse_reportedon']), ticks(triggerOutputs()?['body/hse_occurredon'])), 864000000000)), 1)` |
| Action has no owner | `empty(triggerOutputs()?['body/_hse_owner_value'])` |
| Text field is blank | `empty(triggerOutputs()?['body/hse_description'])` |

**Careful with choice columns.** A Dataverse choice arrives as an integer, and that integer depends on the option set in your environment. Comparing it to a string can silently never match. Two safe approaches:

- Compare against the **formatted value** the trigger also returns: `equals(triggerOutputs()?['body/hse_type@OData.Community.Display.V1.FormattedValue'], 'Fatality')`. The label must match your environment's language.
- Better: add a **Yes/No column** for the decision (for example `hse_serious`). A business rule sets it, the flow reads it, and the flow stops depending on option set integers.

---

## 3. Dataverse trigger: filtering rows

Trigger **When a row is added, modified or deleted**, change type `Added`. Use **Select columns** to shrink the payload and **Filter rows** for the condition. Filter rows takes OData syntax:

```
hse_recordable eq true
```
```
hse_closedon eq null and hse_duedate lt 2026-12-14
```
```
_hse_site_value eq 00000000-0000-0000-0000-000000000000
```

Replace the GUID with a real site id; the `_..._value` pattern is how a lookup is filtered. Without a filter, the flow runs on every change in the table, which is how flows get slow and expensive.

---

## 4. Trigger conditions (so the flow does not even start)

In the trigger's **Settings → Trigger conditions**:

```
@equals(triggerOutputs()?['body/hse_recordable'], true)
```

This stops the run before it consumes anything. Prefer it to an `If` inside the flow when the condition is stable.

---

## 5. Approval pattern (permit to work)

1. Trigger: row added on `hse_permit`, filter rows on the draft status.
2. Action **Start and wait for an approval**, type *Approve/Reject - First to respond*, assigned to the safety officer.
3. Condition: `equals(outputs('Start_and_wait_for_an_approval')?['body/outcome'], 'Approve')`
4. On approve: **Update a row**, setting the permit to approved and writing `hse_approvedby` and `hse_approvedon`.
5. On reject: update to rejected and post the comment back to the requester.

The Approvals connector is **Standard**, so it adds no premium licence requirement. Confirm that on the connector page before promising it.

---

## 6. Reminder and escalation (corrective actions)

A scheduled flow, once a day:

1. **List rows** from `hse_actions`, filter rows: `hse_closedon eq null and hse_duedate le addDays(utcNow(), 7)`
2. **Apply to each**: remind the owner with the action and its due date.
3. Second **List rows**, filter rows: `hse_closedon eq null and hse_duedate lt utcNow()`, and send the escalation to the manager.

Two lists, two messages. One list with an `If` inside also works, but two lists are easier to read and to switch off separately.

---

## 7. An email body that survives Outlook

Keep the HTML simple and put the fields in a table. Outlook ignores much modern CSS.

```html
<p>A new incident was reported.</p>
<table cellpadding="6" cellspacing="0" border="1">
  <tr><td><b>Reference</b></td><td>@{triggerOutputs()?['body/hse_number']}</td></tr>
  <tr><td><b>Type</b></td><td>@{triggerOutputs()?['body/hse_type@OData.Community.Display.V1.FormattedValue']}</td></tr>
  <tr><td><b>Site</b></td><td>@{triggerOutputs()?['body/_hse_site_value@OData.Community.Display.V1.FormattedValue']}</td></tr>
  <tr><td><b>Description</b></td><td>@{triggerOutputs()?['body/hse_description']}</td></tr>
</table>
```

Build the record link from an environment variable, not from a hard-coded URL.

---

## 8. Two rules that save flows

1. **Never loop over everything.** Filter at the trigger or in `List rows`; a flow reading the whole table daily will hit limits and cost.
2. **Never put a secret in a flow action.** Use a connection, a solution environment variable, or Key Vault.
