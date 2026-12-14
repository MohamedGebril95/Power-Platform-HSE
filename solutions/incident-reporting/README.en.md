# Incident and near-miss reporting solution

This is not a template or a pile of formulas. It is a **complete solution** for one of the scenarios in this repository, end to end: the report, the triage, the corrective action tracked to closure with evidence, and the indicators a manager actually asks for.

## The problem it solves

On most industrial sites a report starts on paper or in a WhatsApp message, ends in a meeting, and a month later nobody knows who owned it or what was done. This system runs on four questions:

1. **Who reported what?** A worker submits from a phone in under a minute.
2. **Who saw it?** The supervisor gets it immediately and opens an investigation.
3. **Who owns the action, and by when?** Every action has an owner, a due date and evidence.
4. **Was it actually closed?** Closure needs a second person to look at the evidence.

## What is inside

| Folder | Contents |
|---|---|
| [`data/`](data/) | The 6-table schema (`SCHEMA.en.md`), CSVs, sample data |
| [`app/`](app/) | Screens (`APP.en.md`) and the Power Fx in [`app/powerfx/`](app/powerfx/) |
| [`flows/`](flows/) | The four flows, every step and expression |
| [`powerbi/`](powerbi/) | Model and pages (`MODEL.en.md`), the measures (`measures.dax`), and a ready PBIP starter kit in [`powerbi/starter/`](powerbi/starter/README.en.md) |
| [`guides/`](guides/) | **The step-by-step build guide** in English and Arabic, plus environment and costs |
| [`reference/`](reference/) | The verification table: every technical claim and its official link |

## Start here

1. Read [`guides/ENVIRONMENT-AND-COSTS-EN.md`](guides/ENVIRONMENT-AND-COSTS-EN.md) **before signing up for anything**. It contains a 2026 change that matters.
2. Read [`guides/BUILD-GUIDE-EN.md`](guides/BUILD-GUIDE-EN.md) all the way through, then start building.
3. When you need detail, go to the file that owns it: schema, screens, flows, measures.

## The warning you should read

> **Nothing in this solution has been run on a real Power Platform environment.** Tables, formulas, flows and measures are written and reviewed and grounded in Microsoft's documentation, but nobody has built it end to end on a tenant. [`reference/VERIFICATION.md`](reference/VERIFICATION.md) states, item by item, what is documented and what is assumed.

## Licensing: what is free and what is not

- **Free to learn:** the 30-day Power Apps trial plus Power BI Desktop.
- **Paid:** continued use (Power Apps Premium), sharing Power BI reports (Pro), anything after the trial ends.
- **Connectors:** Dataverse is **Premium**; Approvals, Outlook and Teams are **Standard**.

Full detail, including exactly which step needs money, is in [`guides/ENVIRONMENT-AND-COSTS-EN.md`](guides/ENVIRONMENT-AND-COSTS-EN.md).

## What this solution does not have

Said plainly in every file: no offline use, no direct camera capture, no advanced error handling in the flows, no RLS in Power BI, no SLA engine for investigations. Each one is in the "after this" list in the guide.

## Licence

[MIT](../../LICENSE), like the rest of the repository.
