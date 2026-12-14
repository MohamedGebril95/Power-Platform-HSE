# Copilot Studio: a conversational agent (paid by consumption)

[العربية](README.md) | [English](README.en.md)

**First and most important:** Copilot Studio is **not free**. It runs on **Copilot Credits** consumed as the agent is used. Any claim about a "free safety bot" on Copilot Studio has to account for credit consumption.

What **is** open source is the samples and helper code Microsoft publishes, not the product.

---

## microsoft/CopilotStudioSamples — MIT — 811★ — last update 2026-12-12

https://github.com/microsoft/CopilotStudioSamples

Official samples: agents, channel connections, extending an agent with code, and question-and-answer examples.

---

## Use in HSE: where it fits and where it does not

| Fits | Does not fit |
|---|---|
| Answering a worker's question from your written procedure ("what is the working-at-height procedure?") | Replacing an incident investigation or a risk assessment |
| Guiding a worker through reporting and capturing a first report | Deciding whether an incident is "serious" (that is a documented human decision) |
| Answering questions about available training | Giving medical or first-aid advice |
| Reminding about inspection dates | Acting as the owner of sensitive personal data |

**Rule:** the agent relays information you already wrote; it does not reason about safety. If the answer is not in your source, it must say it does not know and hand over to a person.

---

## Licensing and verification

- Copilot Studio: consumption-based (credits). See `https://learn.microsoft.com/en-us/microsoft-copilot-studio/requirements-licensing-subscriptions`
- The samples: MIT, open source.
- If the agent uses a premium connector, the licence cost grows. See `../../docs/LICENSING-AR.md`.
