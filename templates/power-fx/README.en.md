# Ready Power Fx formulas

[العربية](README.md) | [English](README.en.md)

> **Note:** these files are written and reviewed, but **they have never been run against a real Power Platform environment**. Try them in a test environment before any serious use.

Three formulas covering the most repeated HSE logic. They are written against the schema in `../dataverse-schema/`; the control names inside are examples to match to your screen.

| File | Contents |
|---|---|
| `risk-matrix.fx` | Risk score, rating and colour, plus a warning when the only control is PPE |
| `near-miss-form.fx` | One-screen report form: validation, submit, location, a person's own reports |
| `corrective-action-tracking.fx` | Overdue, escalation, a verification guard on closure, and the 90-day effectiveness check |

## Before you copy any of it

1. **Choice names differ per environment.** In Power Fx a choice column binds to an option set record, and the name in your environment looks like `Severity (hse_hazard)`. Check the name before you rely on `Selected`.
2. **Delegation:** on a large table (thousands of rows) some `Filter` calls are not sent to the server and only search the rows already loaded. Watch for the blue warning in the formula bar, and do not trust a count you have not checked.
3. **These are starting points.** Try them in a test environment and see the result yourself before putting them in an app people use.
4. **No credentials and no environment URLs inside.** If an app needs your environment URL, keep it in a solution environment variable, not in code.

