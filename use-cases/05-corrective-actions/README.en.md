# 05 — Corrective actions

[العربية](README.md) | [English](README.en.md)

## The real problem

Every investigation and every inspection produces actions. A month later half are undone and forgotten, and the other half were "closed" with no evidence. An action that never closed is the first cause of a repeat incident.

## The shape of the build

| Layer | What it does | Component |
|---|---|---|
| Data | The action: source, owner, due date, status, closure evidence | `hse_action` |
| Front end | Each person sees their own actions and uploads closure evidence | Canvas app + model-driven app |
| Automation | Reminder a week before the due date, escalation to the manager when overdue | Scheduled cloud flow |
| Automation | Create an action automatically from a finding or an incident | Flow on create |
| Reporting | Closure rate, average closure time, overdue by site | Power BI |

## The fields that matter

| Field | Why |
|---|---|
| `hse_source` | Where the action came from (incident, inspection, audit, complaint, permit); shows which source generates the most actions |
| `hse_owner` | One named person, not "the team". An action with no owner is an action that will not happen |
| `hse_duedate` | A real due date |
| `hse_priority` | Set from severity |
| `hse_status` | Open / in progress / awaiting verification / closed / cancelled (with reason) |
| `hse_evidence` | An attachment or a description of the evidence |
| `hse_verifiedby` + `hse_verifiedon` | Who confirmed the action actually worked |
| `hse_effectiveness` | Did the problem come back? |

## The critical logic

1. **Closure needs verification.** "Done" from the owner is not "closed". Someone else confirms.
2. **Effectiveness:** if the same incident or finding returns at the same site within 90 days, the action **was not effective**. This is the metric that separates a real system from a form.
3. **Escalation runs on time, not mood.** A notice seven days before the due date; automatic escalation to the manager after it.
4. **An action must be executable.** "Raise awareness" is not an action. A free-text field with no guidance produces unmeasurable actions.

## Open-source pieces

- **`microsoft/powerplatform-actions` (MIT):** once reminders and escalation are daily operations, deployment must be disciplined.
- **`MscrmTools/MsCrmTools.MetadataDocumentGenerator` (GPL-3.0):** document the table for management.
- **`pbi-tools` (AGPL-3.0):** the action report is read in a monthly meeting; versions matter.
- **`microsoft/PowerPlatform-DataverseClient-Python` (MIT):** to analyse historical actions.

## What needs a licence

- App users: Power Apps Premium.
- Email/Teams/Planner: Standard.
- The dashboard: Power BI Pro.

## Where to start

1. `hse_action` with the minimum fields (description, owner, due date, status).
2. One weekly flow listing overdue actions to each owner.
3. After a month, add verification and effectiveness.
