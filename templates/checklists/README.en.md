# Ready checklists

[العربية](README.md) | [English](README.en.md)

| File | Contents |
|---|---|
| `scaffold-inspection.csv` | 25 scaffolding inspection items: foundation, structure, bracing, platform, fall protection, access, electrical, signage, people |
| `hot-work-permit.csv` | 25 hot work permit conditions: preparation, fire equipment, fire watch, cylinders, isolation, closure |
| `jsa-template.csv` | A JSA for work at height with a power tool: 5 steps, hazards, controls, and the control level for each |

## The columns

All files follow the same logic: `section`, `item`, `response` (`yes_no_na`, `text`, `number`, `photo`), `critical` (a failing critical item stops the work), `reference`.

The JSA uses different columns: `step_no`, `step`, `hazard`, `control`, `control_level` (the hierarchy level), `responsible`.

## Turning these into in-app checklists

1. Put each item in a table (or as JSON in an app variable if the list is fixed).
2. Link the item to `hse_finding` or `hse_jsastep`.
3. Make an item with `critical = yes` block submission when it fails, unless a corrective action is raised.

## Important note on the numbers and standards

The figures given (guardrail height, distance for removing combustibles, fire watch duration) are marked **local standard** or **manufacturer instructions** because they differ by country. **Check your own jurisdiction** before relying on any number here. These checklists are a working tool, not a substitute for the official standard.

## The limits

- Not certified by any body, and not taken from a paid standard text (ISO or OSHA).
- Built from common industrial inspection practice.
- They need adapting to your activity: a construction site is not a chemical plant is not a warehouse.
