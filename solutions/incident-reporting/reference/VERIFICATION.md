# Verification: what is documented, what is assumed, what was never run

This file exists because the rest of the package makes technical claims, and a reader deserves to know which ones are backed by Microsoft's own documentation and which ones are somebody's reasonable guess.

**Nothing in this solution has been executed on a Power Platform tenant.** No table was created, no formula was compiled, no flow was run, no measure was evaluated. So every item below is at most "documented", never "tested here". The status column says which is which.

How this was checked: the Microsoft Learn pages listed were fetched on **14 December 2026** and read for the specific claim. Where a page states a limit, a parameter, a menu path or a licensing rule, the claim is marked **Documented**. Where the package relies on behaviour the documentation does not spell out, it is marked **Assumption**, and the build guide tells you how to check it in five minutes.

Status legend: **Documented** = Microsoft's page says it. **Assumption** = plausible, not stated in the documentation, verify in your tenant. **Superseded** = the documentation says it but a newer page changes the answer.

## Environment and licensing

| # | Claim | Used in | Source | Status |
|---|---|---|---|---|
| 1 | The Developer Plan gives a free environment with Dataverse and Power Automate | ENVIRONMENT | https://learn.microsoft.com/en-us/power-platform/developer/plan | Superseded |
| 2 | Signing up for the Developer Plan stopped creating a developer environment on 15 Nov 2026; existing unmanaged environments are suspended from 15 Dec 2026 and deleted from 15 Jan 2027 | ENVIRONMENT, BUILD-GUIDE | https://learn.microsoft.com/en-us/power-platform/important-changes-coming | Documented |
| 3 | Managed Environments rights are not included in the Developer Plan | ENVIRONMENT | https://learn.microsoft.com/en-us/power-platform/admin/managed-environment-licensing | Documented |
| 4 | Standard trial environments remain available | ENVIRONMENT | https://learn.microsoft.com/en-us/power-platform/important-changes-coming | Documented |
| 5 | A developer environment is limited to 2 GB database and 750 flow runs a month | ENVIRONMENT, SCHEMA, FLOWS | https://learn.microsoft.com/en-us/power-platform/developer/plan | Documented |
| 6 | The 30-day Power Apps trial gives Dataverse, premium connectors, Power Automate and model-driven apps, and a free Entra account can be created during signup | ENVIRONMENT, BUILD-GUIDE 1.1 | https://learn.microsoft.com/en-us/power-apps/maker/signup-for-powerapps | Documented |
| 7 | The Dataverse connector is classified Premium for Power Apps and Power Automate | FLOWS, ENVIRONMENT | https://learn.microsoft.com/en-us/connectors/commondataserviceforapps/ | Documented |
| 8 | The Approvals connector is Standard | FLOWS | https://learn.microsoft.com/en-us/connectors/approvals/ | Documented |
| 9 | The Office 365 Outlook connector is Standard | FLOWS | https://learn.microsoft.com/en-us/connectors/office365/ | Documented |
| 10 | The Teams connector is Standard | FLOWS | https://learn.microsoft.com/en-us/connectors/teams/ | Documented |
| 11 | A free Power BI licence cannot share or publish to other people's workspaces; Pro can | MODEL, ENVIRONMENT | https://learn.microsoft.com/en-us/power-bi/fundamentals/service-features-license-type | Documented |
| 12 | Pro allows 8 scheduled refreshes a day and a 1 GB model size in shared capacity | MODEL | https://learn.microsoft.com/en-us/power-bi/fundamentals/service-features-license-type | Documented |

## Data model

| # | Claim | Used in | Source | Status |
|---|---|---|---|---|
| 13 | Dataverse column types include File, Image, Choice, Choices, Lookup, Multiline Text, Autonumber (under Text), Date Only, Yes/No | SCHEMA, BUILD-GUIDE 1.4 | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/types-of-fields | Documented |
| 14 | Autonumber is exposed as a data type under Text, supports prefix, date and sequence formats, defaults to a seed of 1000, and the seed is not carried when a solution is imported | SCHEMA, BUILD-GUIDE 1.4 | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/autonumber-fields | Documented |
| 15 | Columns can use a shared global choice instead of local options | SCHEMA, BUILD-GUIDE 1.3 | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/create-edit-field-portal | Documented |
| 16 | A table can have one Image column, and it is always named `tableImage` | SCHEMA (why File, not Image) | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/create-edit-field-portal | Documented |
| 17 | A lookup column creates the N:1 relationship between the two tables | SCHEMA, BUILD-GUIDE 1.5 | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/data-platform-entity-lookup | Documented |
| 18 | Every solution has a publisher, and the publisher prefix is prepended to the schema names of everything created in it | BUILD-GUIDE 1.2 | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/create-solution | Documented |
| 19 | The default publisher's prefix is randomly assigned (for example `cr8a3`), which is why a named publisher matters | BUILD-GUIDE 1.2 | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/create-solution | Documented |
| 20 | A solution schema CSV is a checklist, not something Dataverse can import | SCHEMA, BUILD-GUIDE 1.6 | (absence of any documented schema-import path for a CSV; data import is documented, schema import is not) | Assumption |

## App

| # | Claim | Used in | Source | Status |
|---|---|---|---|---|
| 21 | The Attachments control uploads and deletes only inside a form, and appears disabled outside one | APP, BUILD-GUIDE 2.4 | https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/controls/control-attachments | Documented |
| 22 | On Power Apps Mobile the Attachments control adds one file at a time; on a browser multiple files and drag-drop work | APP | https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/controls/control-attachments | Documented |
| 23 | Uploading and viewing attachments is not supported in canvas apps inside Teams on Android or iOS | APP | https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/controls/control-attachments | Documented |
| 24 | The control exposes MaxAttachments, MaxAttachmentSize, OnAddFile, OnRemoveFile | APP, powerfx | https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/controls/control-attachments | Documented |
| 25 | A modern Attachments control exists and also works outside a form | APP (upgrade path) | https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/controls/modern-controls/modern-control-attachments | Documented |
| 26 | `Patch(DataSource, Defaults(DataSource), {…})` creates a row; a choice value is patched as `{Value: "Text"}` | powerfx 06 | https://learn.microsoft.com/en-us/power-platform/power-fx/reference/function-patch | Documented |
| 27 | ForAll scoping can collide with same-named fields, and `As` or `ThisRecord` resolves it | powerfx (avoided by design) | https://learn.microsoft.com/en-us/power-platform/power-fx/reference/function-forall | Documented |
| 28 | `Location.Latitude` and `Location.Longitude` return the device position; the device may prompt for permission; continuous location updates drain battery; Enable/Disable control it | APP, powerfx 03 | https://learn.microsoft.com/en-us/power-platform/power-fx/reference/signals | Documented |
| 29 | Canvas apps return the first 500 rows by default, and the Data row limit can be raised to a documented maximum of 10,000 | APP (delegation), BUILD-GUIDE 2.1 | https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/delegation-overview | Documented |
| 30 | `DateDiff` and `DateAdd` are available in canvas apps | powerfx 03, 04, 06 | https://learn.microsoft.com/en-us/power-platform/power-fx/reference/function-dateadd-datediff | Documented |
| 31 | Filtering through a lookup field is delegable in every tenant | powerfx 05 | not stated in the documentation | Assumption (two variants provided) |
| 32 | A global right-to-left switch exists for canvas apps | APP | no Microsoft page found; only community threads | Assumption (not relied on) |
| 33 | Patching a camera image directly into a File column works | APP (listed as not built) | not documented | Assumption (deliberately not used) |

## Flows

| # | Claim | Used in | Source | Status |
|---|---|---|---|---|
| 34 | The trigger "When a row is added, modified or deleted" takes Change type, Scope, Select columns, Filter rows and Delay until | FLOWS 1–4 | https://learn.microsoft.com/en-us/power-automate/dataverse/create-update-delete-trigger | Documented |
| 35 | The Dataverse connector exposes Add a new row, Get a row by ID, List rows, Update a row, Upload a file or an image, Relate rows, Perform an unbound action | FLOWS | https://learn.microsoft.com/en-us/connectors/commondataserviceforapps/ | Documented |
| 36 | A lookup field appears in connector output as `_<field>_value` | FLOWS 1, 2, 4 | not stated in the documentation | Assumption (guide says to pick it from dynamic content) |
| 37 | A choice field arrives in the trigger body as a label, or as an integer plus a formatted-value companion | FLOWS (the coalesce expression) | not stated in the documentation | Assumption (expression covers both) |
| 38 | Approval emails come from a standard account; guest users must approve in Power Automate; Approve/Reject responses are case-sensitive | FLOWS 4 | https://learn.microsoft.com/en-us/connectors/approvals/ | Documented |
| 39 | "Start and wait for an approval" with an Approve/Reject type is the documented modern-approval pattern | FLOWS 4 | https://learn.microsoft.com/en-us/power-automate/modern-approvals | Documented |
| 40 | Creating a Planner task needs a group id, plan id and a user id (not an email) for assignment | FLOWS 2 | https://learn.microsoft.com/en-us/connectors/planner/ | Assumption (optional step, flagged in the guide) |

## Power BI

| # | Claim | Used in | Source | Status |
|---|---|---|---|---|
| 41 | The Dataverse connector for Power BI requires the TDS endpoint to be enabled | MODEL, BUILD-GUIDE 4 | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/data-platform-powerbi-connector | Documented |
| 42 | TCP ports 1433 and/or 5558 must be open, and most proxies do not handle TDS | MODEL | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/data-platform-powerbi-connector | Documented |
| 43 | Import mode is the documented recommendation; DirectQuery is available for near-real-time | MODEL | https://learn.microsoft.com/en-us/power-apps/maker/data-platform/data-platform-powerbi-connector | Documented |
| 44 | TDS access is controlled by an environment setting | MODEL | https://learn.microsoft.com/en-us/power-platform/admin/control-tds-settings | Documented |
| 45 | A choice column arrives in Power BI as its label | MODEL | not stated in the documentation | Assumption (check the Navigator) |
| 46 | A Yes/No column arrives as a boolean | MODEL | not stated in the documentation | Assumption (fallback `= "Yes"` given) |
| 47 | The DAX compiles and returns the stated values | measures.dax | written from https://learn.microsoft.com/en-us/dax/ | Assumption (never executed) |
| 48 | The 750-run and 2 GB arithmetic in FLOWS is our own estimate | FLOWS 3 | derived from claim 5 | Assumption (arithmetic, not documentation) |

## What a reader should do with this table

1. If a claim is **Documented**, trust it over anything you remember from an older tutorial, including older versions of this repository.
2. If a claim is **Assumption**, it takes five minutes to check in your own environment, and the build guide tells you where.
3. If a claim is **Superseded**, the older text still exists in the wild and in this repository's history. Treat the newer page as the truth.

If you find a claim here that is wrong, or a documentation page that now says something different, open an Issue with the URL and the date you read it. That is a real contribution, and it is the only way this file stays honest.
