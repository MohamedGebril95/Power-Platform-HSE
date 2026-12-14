# Ready-to-use templates

[العربية](README.md) | [English](README.en.md)

Everything here is usable today and written from scratch; no code is copied from elsewhere.

| Folder | Contents | Start with |
|---|---|---|
| `dataverse-schema/` | A full schema for 16 HSE tables: the table list, columns and types, and the choice lists | `tables.csv`, then `columns.csv` |
| `power-fx/` | Ready formulas: risk matrix, report form, action tracking | `risk-matrix.fx` |
| `power-automate/` | Expressions, OData filters and flow patterns (notify, escalate, remind) | `expressions.md` |
| `powerbi/` | A Power BI theme plus DAX measures with written definitions | `hse-measures.dax` |
| `alm/` | Ready pipeline files (GitHub Actions and Azure Pipelines) | `github-actions/export-and-deploy.yml` |
| `checklists/` | Inspection, permit and JSA checklists (Arabic/English) | `scaffold-inspection.csv` |

**Language convention:** every Arabic document has an English copy beside it with the same name plus `.en`. Language-neutral files (`.csv`, `.fx`, `.json`, `.yml`, `.dax`) need no second copy; any explanation inside them is in English, with Arabic guidance in the folder README.

**Before using any template:** try it in a test environment. These are considered starting points, not production solutions.
