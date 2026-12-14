# Power BI: a theme and ready measures

[العربية](README.md) | [English](README.en.md)

> **Note:** these files are written and reviewed, but **they have never been run against a real Power Platform environment**. Try them in a test environment before any serious use.

| File | Contents |
|---|---|
| `hse-theme.json` | A Power BI colour theme (calm base colours, clear good/neutral/bad states) |
| `hse-measures.dax` | 14 ready measures: TRIR, LTIFR, severity rate, near-miss ratio, overdue actions, days since the last lost-time injury, and a prior-year comparison |

## Using the theme

1. Download the file.
2. In Power BI Desktop: **View → Themes → Browse for themes** and pick it.
3. To change the colours, open the file in any text editor and edit `dataColors`. Order matters: the first colour is the primary one.

## Using the measures

1. Open `hse-measures.dax` and read the first 20 lines: they describe the assumed model (FactIncident, FactHours, FactAction, DimDate, DimSite).
2. If your model differs, change the table and column names in the measures. **Do not change the formulas themselves** before you understand them.
3. Add the measures one at a time, and check the number against data you already know.
4. Mark `DimDate` as the date table before using the prior-year comparison.

## The definitions are inside the file, on purpose

Every measure carries its written definition. TRIR moves a lot depending on what counts as a recordable case and as an hour worked. Without a written definition, the number is arguable in every meeting.

## The limits

- **Not a ready model.** This is measure code, not a `.pbix` file. You build the model.
- **Hours worked may not be in Dataverse.** It usually comes from HR or payroll. Without it these metrics cannot be calculated correctly, and there is no technical fix for that.
- **No real data and no names.** Code only.

