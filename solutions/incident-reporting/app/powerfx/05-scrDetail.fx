// ============================================================
// Screen: scrDetail  (تفاصيل البلاغ)
// Read-only view plus the corrective actions that came out of it.
// ============================================================

// ---------- scrDetail.OnVisible ----------
ViewForm(frmDetail)

// ---------- frmDetail.DataSource ----------
hse_incidents

// ---------- frmDetail.Item ----------
gvSelectedIncident

// ---------- frmDetail.DefaultMode ----------
FormMode.View

// ---------- galActions.Items ----------
// Two forms work. The first is the most readable; the second avoids a delegation
// warning on some tenants. Try the first, and switch if the app complains.
Filter(hse_correctiveactions, hse_incident.hse_incidentid = gvSelectedIncident.hse_incidentid)
// Filter(hse_correctiveactions, hse_incident = gvSelectedIncident)

// ---------- Inside the action gallery ----------
// lblActionTitle.Text          ThisItem.hse_title
// lblActionOwner.Text          ThisItem.hse_ownername & " · " & Text(ThisItem.hse_duedate, "dd/mm/yyyy")
// lblActionStatus.Text         ThisItem.hse_status.Value
// shpActionStatus.Fill         Same Switch as scrMyReports, kept in 08-helpers.fx
// lblActionOverdue.Text        If(ThisItem.hse_duedate < Today() && ThisItem.hse_status.Value <> "Verified closed", "متأخر", "")

// ---------- lblActionCount.Text ----------
CountRows(galActions.AllItems) & " إجراء تصحيحي"

// ---------- lblRootCause.Text ----------
If(IsBlank(gvSelectedIncident.hse_rootcause.Value),
    "السبب الجذري: لسه متحددش",
    "السبب الجذري: " & gvSelectedIncident.hse_rootcause.Value)

// ---------- btnBack.OnSelect ----------
Back()

// ---------- btnDetailEdit.Visible ----------
// Only a supervisor or HSE officer may change a report after submission.
gvIsSupervisor

// ---------- btnDetailEdit.OnSelect ----------
EditForm(frmDetail);
Navigate(scrTriage, ScreenTransition.CoverRight)
