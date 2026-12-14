# 06 — Training and competency

[العربية](README.md) | [English](README.en.md)

## The real problem

Certificates live in a spreadsheet, dates expire unnoticed, and the sharpest risk of all: someone operates equipment they were never trained on, and nobody knows until an incident.

## The shape of the build

| Layer | What it does | Component |
|---|---|---|
| Data | Worker, course, training record, competency (competent or not) | `hse_worker`, `hse_course`, `hse_trainingrecord`, `hse_competency` |
| Front end | Record attendance and attach the certificate | Canvas app |
| Automation | Notice 60 and 30 days before expiry | Scheduled flow |
| Automation | Block a permit when the required competency has expired | Validation flow before approval |
| Reporting | Competency matrix, expired certificates, training completion | Power BI |

## Attended, competent, authorised

The most important distinction in this scenario, and most systems blur it:

| Concept | Meaning |
|---|---|
| **Attended training** | They were trained, possibly passed |
| **Competent** | Trained + worked under supervision + assessed, and a named person signed it off |
| **Authorised** | Competent + permitted to do that task, at that site, on that equipment |

The app must keep the three apart. Recording "attended a course" and treating it as competent gives a false sense of safety.

## Tables and fields

| Table | Key fields |
|---|---|
| `hse_worker` | Name, ID number, job, site, contractor or employee, hire date |
| `hse_course` | Course name, type, validity in months, who it is mandatory for |
| `hse_trainingrecord` | Worker, course, attendance date, result, calculated expiry, certificate attachment |
| `hse_competency` | Worker, skill/task, level, approver, approval date, expiry |

## The critical logic

1. **Expiry is calculated, never typed.** `DateAdd(attendanceDate, validityMonths, Months)`. Typed dates drift.
2. **Notify early enough.** 60 days for long certificates, 30 for short ones. A notice on the expiry date is useless.
3. **Link to permits:** if a permit type needs a competency and it has expired, the permit cannot open. That link turns the record from an archive into a system.
4. **Contractors belong in the same table,** with an employment-type field. Otherwise you track half the workforce.
5. **No medical detail here.** Medical fitness is a separate, more sensitive topic. Store "fit / not fit + review date" only, never clinical detail.

## Open-source pieces

- **`microsoft/PowerPlatform-DataverseClient-Python` (MIT):** the competency matrix usually lives in Excel; moving it by code is cleaner and faster.
- **`MscrmTools/MsCrmTools.MetadataDocumentGenerator` (GPL-3.0):** document the tables; HR and auditors both ask about worker data.
- **`microsoft/powercat-creator-kit` (MIT):** the attendance screen on mobile.
- **`pbi-tools` (AGPL-3.0):** the competency report is read in audits.

## What needs a licence

- App users: Power Apps Premium.
- Email/Teams: Standard.
- The dashboard: Power BI Pro.

## Where to start

1. `hse_worker`, `hse_course`, `hse_trainingrecord` only.
2. A calculated expiry column plus one reminder flow.
3. Once that works, add `hse_competency` and the permit link.
