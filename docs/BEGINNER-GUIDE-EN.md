# Beginner guide: from zero to your first safety solution on Power Platform

[العربية](BEGINNER-GUIDE-AR.md) | [English](BEGINNER-GUIDE-EN.md)

This guide is written for someone who has never used Power Platform. You do not need to write code. Each step gives the button name in English as it appears on screen, with a plain explanation.

---

## 1. What is Power Platform?

Four Microsoft products that work together:

| Product | What it does | Safety example |
|---|---|---|
| **Power Apps** | Build an app (mobile or web) without code | A supervisor logs an inspection on site |
| **Power Automate** | Automation: "when this happens, do that" | A serious incident triggers an immediate alert to the manager |
| **Power BI** | Reports and dashboards | Recordable injuries and overdue actions on one page |
| **Copilot Studio** | A conversational agent (paid by consumption) | An agent answering a worker's safety question |

**Dataverse** is the database where you store everything, and it is part of the platform. Any serious solution starts here.

---

## 2. A free developer account (first step)

1. Open `https://powerapps.microsoft.com` and choose **Try free** or **Sign up free**.
2. Sign-up needs a **work or school email**, not a personal one (outlook.com, gmail). If you do not have one, ask your employer's IT for a developer environment.
3. This free account is the **Power Apps Developer Plan**. It gives you:
   - development environments to build in,
   - 2 GB of Dataverse,
   - up to 750 automation runs a month.

**Important:** the plan is for **development and testing only**. It must not run a real solution for your team in production. Real use needs a licence (see `LICENSING-EN.md`).

---

## 3. What is an environment, and what is a solution?

- **Environment:** a separate space holding your data and apps, like a standalone server. The golden rule: **do not work in the Default environment.** Create one named after the project.
- **Solution:** a container holding everything the project needs (tables, apps, automation, reports) so it can travel between environments. Without it, moving work from a test environment to production is manual and painful.

**ALM** means: development → test → production, each move done with a solution and a review. You do not need this on day one, but knowing it exists stops you designing yourself into a corner.

---

## 4. Your first solution: five steps in order

### Step 1: tables before anything else
Open `templates/dataverse-schema/` and read `tables.csv` and `columns.csv`. There is a ready schema for incidents, inspections, hazards, permits, actions and training. Start with two tables only: **Incidents** and **Corrective actions**. Every extra table early on slows the project down.

In Power Apps: **Tables → New table**, then add the columns from `columns.csv`.

### Step 2: a simple canvas app for mobile
**Create → Blank canvas app → Phone**. Four screens are enough:
1. A home screen with two buttons: "Report an incident" and "Report a near miss".
2. The report screen: type picker, description, photo, and location from `Location.Latitude` and `Location.Longitude`.
3. "My reports".
4. A confirmation screen.

Use `templates/power-fx/` as the starting point for the formulas.

### Step 3: the notification automation
In Power Automate: **Create → Automated cloud flow**. The trigger is **When a row is added, modified or deleted** on the incidents table. First action: **Send an email (V2)** or a Teams message. Condition: if the type is "serious incident", alert the manager immediately. Ready-made expressions are in `templates/power-automate/`.

### Step 4: a model-driven app for the office
**Create → Blank app → Model-driven**. It runs on the same tables and gives you search, lists and forms without building screens. Good for the HSE team at a desk.

### Step 5: the dashboard
Install **Power BI Desktop** (free, Windows) from `https://powerbi.microsoft.com/desktop/`. Connect it to Dataverse and add the measures from `templates/powerbi/hse-measures.dax`. Sharing with the team needs a Power BI Pro licence (see `LICENSING-EN.md`).

---

## 5. When do the open-source tools earn their place?

You do not need them in week one. They help in this order:

| Stage | Tool | What it gives you |
|---|---|---|
| Building your first app | none | Focus on the platform itself |
| The schema grows and gets messy | XrmToolBox (Windows) | See and document tables and relationships |
| One person becomes a team | `powerplatform-actions` or `powerplatform-build-tools` | Move solutions between environments automatically |
| Nobody knows who changed what | XrmToolBox + SolutionLayersExplorer | See who changed what |
| Many reports needing versions and backup | `pbi-tools` | Put Power BI reports under Git |
| You want automated testing | `power-platform-playwright-samples` | Automated tests instead of manual clicking |

---

## 6. Terms you will meet

| Term | Plain meaning |
|---|---|
| Environment | A separate space for apps and data |
| Solution | A container of your project's components, so it can move |
| Dataverse | The platform's database |
| Table / Entity | Like a spreadsheet, with relationships and permissions |
| Column | A field on a table |
| Choice | A fixed picklist (e.g. minor / moderate / serious) |
| Canvas app | An app whose screens you design (flexible, good for mobile) |
| Model-driven app | An app generated from your tables (fast, good for the office) |
| Connector | A link to another product (Outlook, SharePoint, SQL...) |
| Premium connector | A connector that needs a paid licence (e.g. SQL Server) |
| Cloud flow | Automation running in the cloud |
| Security role | Who may see and change what |
| Business unit | An organisational unit (site/department) used to separate data |
| Managed / Unmanaged solution | Managed for distribution / unmanaged for building |
| pac CLI | Microsoft's command-line tool for solutions |
| ALM | Application lifecycle management: dev → test → production |

---

## 7. Mistakes beginners repeat

1. **Starting with the app instead of the data.** A screen takes a day to build; a wrong table takes a month to fix. Start with tables.
2. **Using SharePoint as the database for an HSE solution.** Fine for simple reports, but safety metrics and rates need relationships and Dataverse.
3. **Working in the Default environment.** Everything mixes together and there is no safe place to test.
4. **Forgetting security roles.** The day the team joins, they see data they should not. Decide on day one who may see another site's data.
5. **Testing with real data.** An injury record with a name and a diagnosis does not belong in a trial environment.
6. **Showing a metric with no written definition.** TRIR and LTIFR swing widely depending on what counts as a recordable case and as an hour worked.

---

## 8. Your next step

1. Create the free account.
2. Read the use case closest to your work in `use-cases/`.
3. Build two tables and a two-screen app. Nothing more.
4. Once it works, build on it.
