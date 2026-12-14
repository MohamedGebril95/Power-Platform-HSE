# Power Automate expressions and patterns

[العربية](README.md) | [English](README.en.md)

> **Note:** these files are written and reviewed, but **they have never been run against a real Power Platform environment**. Try them in a test environment before any serious use.

`expressions.en.md` holds the expressions and filters that recur in almost every safety flow: dates, conditions, Dataverse row filters, trigger conditions, the approval pattern, reminders and escalation, and an email body that renders in Outlook.

## The five things that matter most

| Thing | Why |
|---|---|
| `formatDateTime` and `convertFromUtc` | Every HSE report is read in site time, not UTC |
| Filter rows on the trigger | Without it the flow runs on every change: slower and more expensive |
| Trigger condition | Stops the run instead of checking inside the flow |
| The approval pattern | Permits and corrective actions need a recorded, sequential approval |
| Comparing choice columns | The most dangerous silent bug: the underlying number changes per environment |

## Rules that matter

1. **Never put a secret in an action.** Use a connection or an environment variable, not a text field.
2. **Never put your environment URL in the repository.** Keep it in a solution environment variable.
3. **Filter before you loop.** A flow that reads the whole table daily hits run limits and crawls.
4. **Every flow needs an owner and a clear name.** "Flow 1" makes maintenance impossible.

