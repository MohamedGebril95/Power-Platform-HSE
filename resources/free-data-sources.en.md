# Free, official safety data

[العربية](free-data-sources.md) | [English](free-data-sources.en.md)

This data makes a dashboard real on day one, before you have company data. It is useful in one main way: a **demo** or a **benchmark**. Do not present it as your own numbers.

| Source | What it gives | Link | Verified |
|---|---|---|---|
| **OSHA Data** | Inspection and citation data, electronically submitted injury and illness data, severe injury and fatality reports | https://www.osha.gov/data | opened 2026-12-14 |
| **OSHA ITA — establishment data** | Form 300A summary data per establishment, and from 2024 case detail from Forms 300 and 301 (OIICS coding added in the 2023 and 2024 updates) | https://www.osha.gov/Establishment-Specific-Injury-and-Illness-Data | opened 2026-12-14 |
| **OSHA — electronic reporting** | Requirements for submitting injury and illness data (Forms 300, 300A, 301) and the reporting rules | https://www.osha.gov/injuryreporting | opened 2026-12-14 |
| **HSE (UK) — statistics** | National figures for fatal and non-fatal injuries and work-related ill health | https://www.hse.gov.uk/statistics/ | opened 2026-12-14 |
| **HSE — RIDDOR** | UK rules for reporting injuries, diseases and dangerous occurrences, and the forms | https://www.hse.gov.uk/riddor/ | opened 2026-12-14 |
| **EU-OSHA — OiRA** | Free interactive risk assessment tools for small and medium businesses, by sector and by country | https://oira.osha.europa.eu | opened 2026-12-14 |
| **ILO** | International labour standards, references and awareness material | https://www.ilo.org/ | opened 2026-12-14 |

## Licensing: read before you publish

| Source | Licence (approximate) | What you need to do |
|---|---|---|
| OSHA | US government works are generally public domain | Check the terms page on osha.gov before republishing |
| HSE (UK) | Open Government Licence v3.0 (stated on HSE pages) | Attribute the source |
| EU-OSHA / OiRA | Free tools to use | Check the site's terms; commercial reuse of its files needs a look |
| ILO | Material with attribution | Check the terms of use |

**The rule:** free data still needs **attribution**. Put the source, the year and the download date on the dashboard.

## Using it in Power BI

1. Download the file (CSV or Excel) from the site.
2. Load it in Power BI Desktop as **Text/CSV**.
3. Build a dimension (site/sector/year) and a fact (cases/hours).
4. Create a page called "External benchmark" and keep it visually separate from your own pages so nobody confuses them.

**Do not** build an automated scraper against a government site without permission. Download the file by hand and refresh it quarterly.

## A note on privacy

This data is **public** and anonymised at establishment level. Do not try to join it to your employee data, and do not use it to identify anyone.
