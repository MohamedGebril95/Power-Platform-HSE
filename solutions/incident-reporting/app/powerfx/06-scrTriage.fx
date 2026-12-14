// ============================================================
// Screen: scrTriage  (مراجعة المشرف)
// The supervisor's queue: classify, start an investigation, and create
// the corrective actions that will be tracked to closure.
// ============================================================

// ---------- scrTriage.OnVisible ----------
// The screen is not reachable from the home screen for a Reporter, but hide it
// anyway: a hidden screen is a courtesy, a security role is the real control.
If(!gvIsSupervisor, Notify("الشاشة دي للمشرفين ومسؤولي السلامة.", NotificationType.Warning), Blank());

// ---------- galNew.Items ----------
SortByColumns(
    Filter(hse_incidents, hse_status.Value = "New"),
    "hse_reportedon",
    SortOrder.Ascending
)

// ---------- Inside the queue gallery ----------
// lblQTitle.Text      ThisItem.hse_title
// lblQMeta.Text       ThisItem.hse_number & " · " & ThisItem.hse_site.hse_name & " · " & ThisItem.hse_category.Value
// lblQSeverity.Text   ThisItem.hse_severity.Value
// shpQSeverity.Fill   Switch(ThisItem.hse_severity.Value, "Permanent or fatal", gvColorDanger, "Lost time", gvColorWarn, "Medical treatment", gvColorInfo, gvColorMuted)

// ---------- btnStartInvestigation.OnSelect ----------
// Two days is the default investigation deadline used in this package.
// Change the 2 to whatever your procedure says; it is a business rule, not a technical one.
Patch(hse_incidents, galNew.Selected, {
    hse_status: {Value: "Investigating"},
    hse_triagedbyemail: gvUserEmail,
    hse_triagedon: Now(),
    hse_investigationduedate: DateAdd(Now(), 2, TimeUnit.Days)
});
Notify("البلاغ بقى تحت التحقيق. ميعاد التحقيق " & Text(DateAdd(Now(), 2, TimeUnit.Days), "dd/mm/yyyy"), NotificationType.Success, 5000);
Refresh(hse_incidents)

// ---------- btnReject.OnSelect ----------
// Duplicate or not a safety event. Say why: a rejection with no reason gets re-reported.
Patch(hse_incidents, galNew.Selected, {
    hse_status: {Value: "Rejected"},
    hse_triagedbyemail: gvUserEmail,
    hse_triagedon: Now(),
    hse_rootcausenotes: txtRejectReason.Text
});
Notify("البلاغ اترفض. اكتب سبب الرفض دايماً.", NotificationType.Information, 5000);
Refresh(hse_incidents)

// ---------- cmbActionOwner.Items ----------
Filter(hse_team, hse_isactive = true, hse_role.Value <> "Reporter")

// ---------- cmbActionOwner.DisplayFields ----------
["hse_name"]

// ---------- cmbActionType.Items ----------
["Engineering control", "Administrative control", "PPE", "Training", "Procedure or document", "Inspection or audit", "Other"]

// ---------- cmbActionPriority.Items ----------
["Low", "Medium", "High", "Critical"]

// ---------- btnAddAction.OnSelect ----------
If(
    IsBlank(txtActionTitle.Text) || IsBlank(cmbActionOwner.Selected.hse_email) || IsBlank(dtpActionDue.SelectedDate),
    Notify("الإجراء محتاج عنوان، مالك، وميعاد.", NotificationType.Warning, 5000),
    Patch(hse_correctiveactions, Defaults(hse_correctiveactions), {
        hse_title: txtActionTitle.Text,
        hse_incident: galNew.Selected,
        hse_actiontype: {Value: cmbActionType.Selected.Value},
        hse_priority: {Value: cmbActionPriority.Selected.Value},
        hse_owneremail: cmbActionOwner.Selected.hse_email,
        hse_ownername: cmbActionOwner.Selected.hse_name,
        hse_duedate: dtpActionDue.SelectedDate,
        hse_status: {Value: "Open"}
    });
    Notify("الإجراء اتسجل. المالك هيوصله إشعار من الأتمتة.", NotificationType.Success, 5000);
    Reset(txtActionTitle);
    Reset(cmbActionOwner);
    Reset(dtpActionDue);
    Set(gvTriageActionCount,
        CountRows(Filter(hse_correctiveactions, hse_incident.hse_incidentid = galNew.Selected.hse_incidentid)))
)

// ---------- lblTriageActionCount.Text ----------
// How many actions already hang off the selected report. A report with zero
// actions should not be closed; that is the point of the whole solution.
CountRows(Filter(hse_correctiveactions, hse_incident.hse_incidentid = galNew.Selected.hse_incidentid)) & " إجراء مرتبط بالبلاغ"

// ---------- btnActionsOpen.OnSelect ----------
// Move the report forward once the actions exist and the investigation is written up.
Patch(hse_incidents, galNew.Selected, {hse_status: {Value: "Actions open"}});
Refresh(hse_incidents)
