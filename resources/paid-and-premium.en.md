# What costs money: an explicit list

[العربية](paid-and-premium.md) | [English](paid-and-premium.en.md)

This file exists so nobody builds a plan on the assumption that something free is not. Full detail is in `../docs/LICENSING-EN.md`; this is the summary.

| Item | Paid? | Minimum you need | Reference |
|---|---|---|---|
| Power Platform itself | **Yes**, for production | A licence per user (Power Apps Premium: $20/user/month paid yearly, verified 2026-12-14) | `docs/LICENSING-EN.md` |
| Power Automate with a premium connector | **Yes** | A Premium licence, or a Process licence for unattended automation | learn.microsoft.com/en-us/power-platform/admin/power-automate-licensing/types |
| Power BI for sharing | **Yes** | Pro at $14 or PPU at $24 (verified 2026-12-14) | microsoft.com/en-us/power-platform/products/power-bi/pricing |
| Copilot Studio | **Yes** | Credit consumption | learn.microsoft.com/en-us/microsoft-copilot-studio/requirements-licensing-subscriptions |
| The ISO 45001 standard | **Yes** | CHF 196 for the text | iso.org/standard/63787.html |
| ANSI / BS / ASTM standards | **Yes** | Buy each standard | iso.org/standards.html (overview) |
| Ready-made HSE apps on AppSource | **Mostly yes** | A licence or subscription from the vendor | — |

## Ready-made HSE apps: why they are not here

There are ready safety apps on AppSource. They are **not in this repository** for two reasons:
1. Most are **paid or licence-gated**, and this repository lists only free and open-source things.
2. Their licensing, prices and features change, so any table written here is out of date within weeks.

If you need to compare them, open AppSource yourself and read the final price and the number of users required.

## What is **not** paid (so there is no confusion)

- Power Apps Developer Plan: free for development and testing, **not production**.
- Power BI Desktop: free. Sharing is what costs.
- Power Platform CLI (pac): free, but not open source.
- Every tool in `tooling/`: open source and free, provided the licence is respected.
- OiRA (European risk assessment tools): free.
- OSHA and HSE data: free, with attribution.
