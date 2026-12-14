# Contributing to this repository

[العربية](CONTRIBUTING.md) | [English](CONTRIBUTING.en.md)

This repository exists to be useful to anyone doing health, safety and environment work on Power Platform. Contributing does not require being a programmer, and does not require knowing Git. If you find something wrong, a scenario that is missing, or a translation that could be better, that is exactly what we are looking for.

## Three rules before anything else

1. **Honesty before completeness.** If something is paid, say it is paid. If you are unsure of a number or a price, say you are unsure and when you last saw it. Never claim a tool does something it does not, and never invent star counts, features or dates.
2. **The templates here have never been run against a real Power Platform environment.** That is stated at the top of the README. So if you have tried a template on a real environment, that is the most useful contribution you can make right now: say what worked, what did not, and which platform version you used.
3. **No real data and no secrets.** No worker names or real incident records, and no passwords, tokens, keys or environment URLs. If your example comes from real work, change the names, numbers and sites.

## Easiest contribution: report a mistake (5 minutes, no code)

1. Create a free GitHub account at [github.com/signup](https://github.com/signup).
2. Open the issues page: [github.com/MohamedGebril95/Power-Platform-HSE/issues](https://github.com/MohamedGebril95/Power-Platform-HSE/issues).
3. Click **New issue**. In the title, name the file with the problem (for example `templates/powerbi/README.md`). In the description: what it says, what you think is right, and your source.
4. Click **Submit new issue**. Done.

You do not need to know how to fix it. Reporting it is a contribution.

## Fix a word or a line: from the browser

1. Open the file you want to change on GitHub.
2. Click the pencil icon ✏️ (Edit this file) at the top right. If you are told you cannot edit, click the fork icon first (that makes your own copy).
3. Edit the text.
4. Under the page, in **Commit changes**, write one line saying what you changed, and choose **Create a new branch for this commit and start a pull request**.
5. Click **Propose changes**, then **Create pull request**.

## Add a new HSE scenario

The scenarios live in `use-cases/`, one folder each named with a number and the topic (for example `01-incident-near-miss/`). Before you write, open an issue and tell us:

- The real problem the scenario solves.
- The five layers: data, front end, automation, reporting, and the assistant if there is one.
- The tables and fields it needs.
- The open-source tools that help, and their licences.

Once the issue has agreement, copy an existing scenario folder and follow the same shape: `README.md` in Arabic and `README.en.md` in English.

## Content rules

- **Bilingual:** every Arabic document has an English copy beside it with the same name plus `.en` (in `docs/` the shape is `NAME-AR.md` and `NAME-EN.md`). Language-neutral files (`.csv`, `.fx`, `.json`, `.yml`, `.dax`) need only one copy.
- **Every external tool's licence is written beside it**, verified from the repository itself, not from an article or from memory.
- **No advertising or promotion** for a tool, company or paid course.
- **Links are complete and verified**, and a figure that can change is written with the date it was checked.
- **Licence:** contributions go in under the repository's MIT licence.

## If you know Git

Fork, then a branch with a clear name, then a commit message that says what and why, then a pull request against `main`. Keep one pull request to one reason; do not mix a translation fix with a new scenario.

## Review

I will respond to issues and pull requests. If a reply is slow, mention me in the same issue. Small pull requests get reviewed faster. Not every contribution will be merged: if one is declined, I will write why.

## Behaviour

- Respect. No personal attacks, no politics, no campaigning.
- Questions are welcome, however basic. If something in the repository is unclear, ask in an issue; the question itself helps us write it more clearly.
