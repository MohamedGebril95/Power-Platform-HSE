# Power BI: reports and models

[العربية](README.md) | [English](README.en.md)

In HSE the report is what reaches the manager. The solution can be excellent, but if the number on screen is wrong or unclear, trust is gone. These tools help you build the report correctly and keep it that way.

---

## 1. pbi-tools — AGPL-3.0 — 459★ — last update 2026-01-30

https://github.com/pbi-tools/pbi-tools

**What it does:** takes a Power BI file (`.pbix`), turns it into text files you can keep on Git, and rebuilds it. You can see what changed in the report between one month and the next.

**AGPL-3.0:** internal use is unrestricted. If you distribute a modified version or offer a service built on it, read the licence first.

**For HSE:** worth it once you have three or more reports and one person edits while another cannot tell what happened.

---

## 2. TabularEditor/TabularEditor — MIT — 1133★ — last update 2026-09-11

https://github.com/TabularEditor/TabularEditor

**What it does:** edits a Power BI data model fast (hundreds of measures at once, organised DAX, performance checks).

**Careful:** this repository is **Tabular Editor 2**, which is open source and free. **Tabular Editor 3** is a separate commercial product with a monthly per-user licence. Do not mix them up, and never describe version 3 as free.

---

## 3. DaxStudio/DaxStudio — Ms-RL — 847★ — last update 2026-12-14

https://github.com/DaxStudio/DaxStudio

**What it does:** writes DAX queries and shows their performance (milliseconds, and which part is slow). The tool that matters when the safety dashboard gets slow.

**Licence:** Microsoft Reciprocal License (Ms-RL), open source with reciprocal terms.

---

## 4. microsoft/powerbi-desktop-samples — MIT — 2289★ — last update 2026-12-01

https://github.com/microsoft/powerbi-desktop-samples

Official Power BI sample files for each monthly release. Good for learning design and modelling patterns.

---

## 5. microsoft/PowerBI-visuals-tools — MIT — 451★ — last update 2026-12-04

https://github.com/microsoft/PowerBI-visuals-tools

If you need a custom visual (a risk heat map over a site plan, for example), this is the official route.

---

## 6. microsoft/fabric-samples — MIT — 658★ — last update 2026-12-07

https://github.com/microsoft/fabric-samples

Microsoft Fabric samples (the platform Power BI grows into when data gets big). Useful when your data comes from several systems and needs combining.

---

## Licensing note

Power BI Desktop is **free**, but **sharing** reports needs a licence: Pro at $14/user/month or Premium Per User at $24 (verified 14 December 2026). A free account builds a report but cannot share it. Details in `../../docs/LICENSING-EN.md`.

## The measures are ready

The core HSE measures (TRIR, LTIFR, overdue-action rate) are in `../../templates/powerbi/hse-measures.dax`, each with a written definition.
