# 03 — Risk assessment and JSA

[العربية](README.md) | [English](README.en.md)

## The real problem

The risk assessment is a Word file written in 2021 that nobody has opened since. The JSA is written before the job and then filed away. Hazards are known on paper but connected neither to the work nor to the incidents that happen.

## The shape of the build

| Layer | What it does | Component |
|---|---|---|
| Data | Hazard record + assessment (likelihood × severity) + review date | `hse_hazard` + `hse_riskassessment` |
| Data | JSA: task steps, each with its hazards and controls | `hse_jsa` + `hse_jsastep` |
| Front end | The crew writes and signs a JSA on site before starting | Canvas app (steps + controls screen) |
| Automation | Reminder when an assessment passes its review date | Scheduled cloud flow |
| Reporting | Risk heat map, high-risk hazards with no control | Power BI |

## The risk matrix: define it before you use it

The common form: **likelihood (1-5) × severity (1-5) = risk score (1-25)**.

| Score | Rating | Required action |
|---|---|---|
| 1–4 | Low | Acceptable, review annually |
| 5–9 | Medium | Additional controls and monitoring |
| 10–15 | High | An engineering control or a change of method before work starts |
| 16–25 | Unacceptable | Work must not start |

**What makes it work:** the matrix must be **written and approved** in your organisation, not carried in someone's head. Define each level in plain words (severity 4 = "permanent disabling injury"). If definitions differ between sites, the numbers are not comparable.

## The critical logic

1. **Hierarchy of controls:** elimination → substitution → engineering → administrative → PPE. If the only recorded control is "train the worker", that is not a control, it is a hope. The app can flag when a control sits at the weakest end.
2. **Residual risk:** after controls, the score drops. If you do not record it, you do not know whether the control worked.
3. **Link hazards to incidents:** when an incident happens on a task that has a JSA, that must show. It is what keeps the JSA alive.
4. **A review date is mandatory.** A hazard without a review date ages and is forgotten.

## Open-source pieces

- **`microsoft/Power-Fx` (MIT):** to see exactly how to write the scoring formula, the engine and playground are there. The ready formula is in `../../templates/power-fx/risk-matrix.fx`.
- **`MscrmTools/MsCrmTools.MetadataDocumentGenerator` (GPL-3.0):** document the hazard tables; very useful in audits.
- **`pbi-tools` (AGPL-3.0):** the risk heat map changes monthly.
- **OiRA (free, not on GitHub):** ready risk-assessment tools from the European safety agency, useful as a reference for hazard wording: `https://oira.osha.europa.eu`

## What needs a licence

- App users: Power Apps Premium.
- The dashboard: Power BI Pro.
- ISO 45001, if the system is built on it: **paid**.

## Where to start

1. `hse_hazard` with the minimum fields: description, type, site, related task.
2. The scoring formula from `risk-matrix.fx` in the app.
3. One assessment of a real task, then check with the site team that the definitions make sense.
