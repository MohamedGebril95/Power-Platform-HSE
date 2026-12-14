// ============================================================
// App > OnStart
// Paste into the OnStart property of the App object.
// Runs once when the app opens.
// ============================================================

// 1. Who is signed in? The app never asks for a name; it takes the session identity.
Set(gvUserEmail, User().Email);
Set(gvUserName, User().FullName);

// 2. What role does this person have? Roles live in hse_team.
//    Anyone who is not in the table is treated as a plain Reporter.
//    That default is deliberate: an unknown user can report, but cannot triage.
Set(gvMe, LookUp(hse_team, hse_email = gvUserEmail && hse_isactive = true));
Set(gvRole, If(IsBlank(gvMe), "Reporter", gvMe.hse_role.Value));

// 3. Shorthand flags. Keeping them as variables means a mistake shows up in one place.
Set(gvIsSupervisor, gvRole = "Supervisor" || gvRole = "HSE officer" || gvRole = "Manager");
Set(gvIsManager, gvRole = "Manager");

// 4. Clear anything left over from a previous session.
Set(gvSelectedIncident, Blank());
Set(gvSelectedAction, Blank());
Set(gvLastReport, Blank());

// 5. Screen colours, used by every status badge so the app looks like one product.
Set(gvColorPrimary, RGBA(0, 87, 75, 1));
Set(gvColorDanger, RGBA(198, 40, 40, 1));
Set(gvColorWarn, RGBA(239, 108, 0, 1));
Set(gvColorInfo, RGBA(21, 101, 192, 1));
Set(gvColorOk, RGBA(46, 125, 50, 1));
Set(gvColorMuted, RGBA(97, 97, 97, 1));
