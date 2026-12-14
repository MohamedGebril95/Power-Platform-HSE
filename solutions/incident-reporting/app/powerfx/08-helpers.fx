// ============================================================
// Shared snippets
// Nothing here is a screen. These are the two formulas that get repeated
// on several screens, kept in one place so you copy them once.
// ============================================================

// ---------- Status colour, for any incident status badge ----------
// Copy into the Fill property of the badge shape, replacing ThisItem as needed.
Switch(ThisItem.hse_status.Value,
    "New", gvColorDanger,
    "Triage", gvColorWarn,
    "Investigating", gvColorInfo,
    "Actions open", gvColorWarn,
    "Awaiting verification", RGBA(94, 53, 177, 1),
    "Closed", gvColorOk,
    "Rejected", gvColorMuted,
    gvColorMuted)

// ---------- Days between two dates, tolerant of a missing DateDiff ----------
// Current Power Fx has DateDiff. This fallback works everywhere:
// RoundDown(Now() - ThisItem.hse_reportedon, 0)

// ---------- The one number a manager asks for ----------
// Reports submitted in the last 7 days. Used on scrHome if you add a tile.
CountRows(Filter(hse_incidents, hse_reportedon >= DateAdd(Now(), -7, TimeUnit.Days)))
