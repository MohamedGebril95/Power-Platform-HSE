# Sample data

Five CSVs with the same columns as the schema, for testing the dashboard and the app without inventing your own data.

| File | Rows | Notes |
|---|---|---|
| `hse_site.csv` | 3 | Import first: everything else points at it |
| `hse_team.csv` | 5 | Replace the emails with real ones before testing the flows |
| `hse_incident.csv` | 30 | Six months of mixed incidents and near misses |
| `hse_correctiveaction.csv` | 24 | Mixed statuses, including overdue and verified |
| `hse_exposurehours.csv` | 18 | Six months x three sites |

Two things to know before you import:

1. **Lookups cannot be imported as text.** These files carry a human-readable key (`hse_site_code`, `hse_incident_title`) instead of a GUID. The Dataverse import wizard can map a lookup through a related column, but **that mapping is not verified here**. The reliable path is to type three sites by hand and add reports through the app you build.
2. **`hse_incident_title` is not unique.** It exists to help you match an action to a report by eye. If two reports share a title, the mapping is ambiguous.

The files are UTF-8 with a BOM so Excel opens the Arabic correctly.
