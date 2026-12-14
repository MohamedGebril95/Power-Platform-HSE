# HSE use cases: what the build actually looks like

[العربية](README.md) | [English](README.en.md)

Every scenario follows the same order: the real problem → the shape of the build → the tables it needs → the critical logic you must not skip → the open-source pieces that help → what needs a licence.

| # | Scenario | Core tables | Where it gets hard |
|---|---|---|---|
| 01 | [Incidents and near misses](01-incident-near-miss/README.en.md) | `hse_incident` | Classifying the incident: recordable or not, and who decides |
| 02 | [Inspections and audits](02-inspections-audits/README.en.md) | `hse_inspection`, `hse_finding` | Repeat findings and linking them to actions |
| 03 | [Risk assessment and JSA](03-risk-assessment-jsa/README.en.md) | `hse_hazard`, `hse_riskassessment`, `hse_jsa` | The risk matrix and defining its ratings |
| 04 | [Permit to work](04-permit-to-work/README.en.md) | `hse_permit` | Sequential approvals and the conditions people forget |
| 05 | [Corrective actions](05-corrective-actions/README.en.md) | `hse_action` | Who owns it, when it is due, and proving it worked |
| 06 | [Training and competency](06-training-competency/README.en.md) | `hse_worker`, `hse_trainingrecord`, `hse_competency` | Certificate expiry |
| 07 | [Safety dashboards](07-safety-dashboards/README.en.md) | all of the above | Defining the metric before calculating it |

**Important:** every scenario assumes you have already defined **Site** (`hse_site`) and **Person** (`hse_worker`). Without them, every table fills with free text ("site 3", "Ahmed") and no report can be built.
