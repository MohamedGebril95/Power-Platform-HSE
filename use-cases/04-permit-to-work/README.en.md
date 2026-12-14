# 04 — Permit to work

[العربية](README.md) | [English](README.en.md)

## The real problem

A permit is the most consequential piece of paper on site: hot work, confined space entry, work at height, electrical isolation. The paper is not the problem; the problem is that the conditions written on it (gas tested, isolation confirmed, standby present) are never verified, and the signature becomes routine.

## The shape of the build

| Layer | What it does | Component |
|---|---|---|
| Data | The permit, its type, its conditions and its approvals | `hse_permit` + an approvals record |
| Front end | Request a permit on site, with the mandatory conditions for that type | Canvas app |
| Automation | Sequential approval: supervisor → safety officer → site manager | Cloud flow with Approvals (Standard connector) |
| Automation | Expiry and automatic closure | Scheduled flow |
| Reporting | Active permits, expired-but-unclosed permits, hot work volume | Power BI |

## Mandatory conditions: permits are not interchangeable

| Permit type | Conditions you must not skip |
|---|---|
| Hot work | Fire isolation, extinguisher, fire watch, post-work fire watch |
| Confined space entry | Gas test before and during entry, standby person, rescue plan |
| Work at height | Rescue plan, harness/anchor, weather limits |
| Electrical isolation (LOTO) | Named isolation point, lock and tag, proven dead |
| Excavation | Buried services survey, shoring, fall protection |
| Cold work | The task's own hazards and controls |

**Design it right:** each permit type carries a **condition list**, and the app does not let anyone approve until the conditions are ticked. An empty field is not "fine", it is "not verified".

## The critical logic

1. **Approvals in order.** The safety officer cannot approve before the supervisor. Power Automate's Approvals handles the sequence, and each step must record who approved and when.
2. **Validity is a time window.** A permit has a start and an end. After the end it is dead and needs a new permit, not a verbal extension.
3. **Closure is a second approval, not just a timeout.** Whoever closes the permit confirms the area is clean and the work finished safely.
4. **The permit links to the task and the JSA.** No JSA, no permit.
5. **The record is append-only.** After approval, a change creates a new version. That is what matters in any investigation.

## Open-source pieces

- **`microsoft/powerplatform-actions` (MIT):** permits change often (a new condition, a new type); deployment between environments must be automated and recorded.
- **`MscrmTools/MscrmTools.SolutionLayersExplorer` (GPL-3.0):** if someone changed the permit conditions in production, you can see who and when.
- **`microsoft/PowerApps-Samples` (MIT):** examples of approval screens and workflows.
- **`MscrmTools/MsCrmTools.MetadataDocumentGenerator` (GPL-3.0):** document each permit type's conditions; useful in audits.

## What needs a licence

- Everyone who requests or approves: Power Apps Premium.
- The **Approvals** connector: Standard (verified), no extra licence.
- Linking permits to an ERP or SQL system: the SQL Server connector is **Premium**.

## Where to start

1. One permit type only: **hot work**, because its conditions are clear and bounded.
2. A request screen and an approval screen.
3. One approval flow (the safety officer) before you build the full chain.
