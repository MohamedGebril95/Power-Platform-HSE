# Apps and Dataverse: the language, the schema, connectors, and SDKs

[العربية](README.md) | [English](README.en.md)

This is where most of your time goes on an HSE solution: designing tables, writing Power Fx formulas, and connecting the solution to other systems.

---

## 1. The Power Fx engine — MIT — 3362★ — last update 2026-12-11

https://github.com/microsoft/Power-Fx

**What it is:** the formula language you write app logic in (`If`, `Filter`, `Patch`). This repository holds the **open-source engine** itself, plus a browser playground for learning without opening Power Apps.

**Important:** the engine is open source; the **platform that runs the app is closed**. You can read and contribute to the engine, but running a real app still needs a licence.

**For HSE:** every formula in `../../templates/power-fx/` is Power Fx. If one is unclear, try it in the playground.

---

## 2. Schema and file tooling

### microsoft/PowerApps-Tooling — MIT — 451★ — last update 2026-11-30
Tools to unpack and repack `.msapp` files (a canvas app's file), so you can keep a canvas app on Git in a text form you can diff.
https://github.com/microsoft/PowerApps-Tooling

### microsoft/PowerApps-Samples — MIT — 2014★ — last update 2026-10-29
Microsoft's official samples, including Dataverse, PCF controls and complete apps.
https://github.com/microsoft/PowerApps-Samples

### pnp/powerplatform-samples — MIT — 462★ — last update 2026-11-14
The community sample gallery (PnP). Plenty of ready components; review any sample before putting it in a production solution.
https://github.com/pnp/powerplatform-samples

### microsoft/powercat-creator-kit — MIT — 408★ — last update 2025-03-10
Ready design components for canvas apps (buttons, headers, notifications) so the app looks decent without a designer. **Last updated in 2025**, so check compatibility with your current version.
https://github.com/microsoft/powercat-creator-kit

### microsoft/Power-CAT-Tools — MIT — 111★ — last update 2025-11-06
Tools from Microsoft's Power CAT team: inspecting, documenting and improving apps.
https://github.com/microsoft/Power-CAT-Tools

---

## 3. Connectors

### microsoft/PowerPlatformConnectors — MIT — 1310★ — last update 2026-12-11
Official connector definitions (OpenAPI). This is how you learn to build a **custom connector** to a system you already run (a maintenance system, an attendance system) instead of typing data in by hand.
https://github.com/microsoft/PowerPlatformConnectors

**Licensing:** the code is MIT, but using a connector in a running solution may need a premium licence. The class (Standard/Premium) is stated in the docs: `https://learn.microsoft.com/en-us/connectors/connector-reference/`

---

## 4. Data SDKs (important when you have legacy data)

### microsoft/PowerPlatform-DataverseClient-Python — MIT — 64★ — last update 2026-12-12
The official Python SDK for Dataverse. If thousands of incident records sit in Excel or an old database, this is the cleanest route to move and analyse them.
https://github.com/microsoft/PowerPlatform-DataverseClient-Python

### microsoft/PowerPlatform-DataverseServiceClient — MIT — 316★ — last update 2025-06-12
The .NET SDK for Dataverse, if your team writes C#.
https://github.com/microsoft/PowerPlatform-DataverseServiceClient

### microsoft/PowerPlatform-DataverseModelBuilder — MIT — 24★ — last update 2025-12-31
Generates classes from a Dataverse schema, so you are not typing `hse_incident` by hand in code.
https://github.com/microsoft/PowerPlatform-DataverseModelBuilder

---

## 5. Automated testing

### microsoft/power-platform-playwright-samples — MIT — 47★ — last update 2026-10-28
Microsoft's samples for testing Power Platform apps with Playwright (TypeScript). This is the route Microsoft now recommends instead of the older **Power Apps Test Engine**.
https://github.com/microsoft/power-platform-playwright-samples

**For HSE:** automated tests pay off in one place above all: when you have critical logic (a severity score, a near miss that becomes a permit). Test that logic automatically instead of re-checking it by hand.
