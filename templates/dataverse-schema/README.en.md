# A Dataverse schema for HSE

[العربية](README.md) | [English](README.en.md)

## The files

| File | Contents |
|---|---|
| `tables.csv` | 16 tables: Arabic and English names, logical name, purpose, relationships |
| `columns.csv` | 140 columns: table, Arabic and English names, logical name, type, required, note |
| `choices.csv` | 112 choice values with Arabic and English labels and display order |

## What this actually is

A **build specification**: a considered list of the tables and columns an HSE solution needs. It is **not an import file** you upload to Dataverse in one click.

Microsoft does not offer CSV-to-schema import. The real routes are:
1. Build the tables by hand from these lists in Power Apps (Tables → New table). Slower, but clearest.
2. Build them in a development environment, then export an **unmanaged solution** and move that to any other environment. **This is the preferred route**, and it is what makes ALM possible later.
3. With pac CLI, unpack the solution and edit the XML. That is for experienced makers.

## First: the name prefix

The logical names here start with `hse_` as a model. In Dataverse the prefix comes from the **publisher** and is fixed once per environment. Change `hse_` to your organisation's prefix (for example `contoso_`) before you build, because changing it later hurts.

**Practical advice:** create one publisher named after your organisation with a short prefix, and use it for every table.

## Calculated columns — do it like this

| Column | Calculation |
|---|---|
| `hse_incident.hse_number` | AutoNumber, for example `INC-{YYYY}-{SEQNUM:5}` |
| `hse_inspection.hse_score` | compliant ÷ (compliant + non-compliant). **Not applicable is excluded** |
| `hse_hazard.hse_score` | `hse_likelihood × hse_severity` |
| `hse_hazard.hse_rating` | From the score: 1-4 low / 5-9 medium / 10-15 high / 16-25 unacceptable |
| `hse_trainingrecord.hse_expiryon` | `DateAdd(hse_attendedon, hse_validitymonths, Months)`, empty when validity is zero |
| `hse_action.hse_status` | Moves to "awaiting verification" automatically once evidence is entered |

## Business rules worth adding

1. `hse_incident`: when `hse_status = rejected`, `hse_rejectionreason` is required.
2. `hse_incident`: when `hse_type` is fatality or lost time, `hse_investigationrequired = yes` (and a flow sends the immediate alert).
3. `hse_finding`: when `hse_result = non_compliant`, `hse_severity` is required.
4. `hse_permit`: `hse_validto` must be after `hse_validfrom`.
5. `hse_action`: `hse_duedate` cannot be in the past at creation.
6. `hse_hazard`: when `hse_controllevel = ppe`, `hse_controls` must show that something earlier in the hierarchy is in place; otherwise the control is weak.

## Security roles — the minimum set

| Role | Sees | Can do |
|---|---|---|
| Reporter | Records they created, plus site data | Create a report, read |
| Supervisor | All records for their site | Create, edit, approve limited permits |
| HSE Officer | All sites | Edit, close, investigate |
| Manager | Read everything | Read and approve |

**Note:** separating sites uses Business Units or record-level permissions. With many sites and contractors, Business Units are cleaner.

## The honest limits of this schema

- **It is neither legal nor a standard.** It reflects common industry practice, not the text of ISO 45001 (which is paid) and not one regulator's requirements. Check your own jurisdiction.
- **It is not complete.** Deliberately missing: PPE management, environmental monitoring (emissions, waste), occupational hygiene (exposure measurements), and management of change. Those need their own tables.
- **No medical data here.** Medical fitness and clinical records need a separate design with tighter permissions.
- **Start small.** Sixteen tables is too many at the start. Begin with four: `hse_site`, `hse_worker`, `hse_incident`, `hse_action`.
