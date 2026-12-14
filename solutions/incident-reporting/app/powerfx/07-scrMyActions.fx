// ============================================================
// Screen: scrMyActions  (إجراءاتي)  and  scrActionEdit
// ============================================================

// ---------- scrMyActions.OnVisible ----------
Set(gvMyActionCount,
    CountRows(Filter(hse_correctiveactions,
        hse_owneremail = gvUserEmail,
        hse_status.Value <> "Verified closed",
        hse_status.Value <> "Cancelled")))

// ---------- galMyActions.Items ----------
SortByColumns(
    Filter(hse_correctiveactions,
        hse_owneremail = gvUserEmail,
        hse_status.Value <> "Verified closed",
        hse_status.Value <> "Cancelled"),
    "hse_duedate",
    SortOrder.Ascending
)

// ---------- Inside the action gallery ----------
// lblATitle.Text     ThisItem.hse_title
// lblAMeta.Text      ThisItem.hse_incident.hse_number & " · " & Text(ThisItem.hse_duedate, "dd/mm/yyyy")
// lblAPriority.Text  ThisItem.hse_priority.Value
// lblADue.Text       If(ThisItem.hse_duedate < Today(), "متأخر " & DateDiff(ThisItem.hse_duedate, Today(), TimeUnit.Days) & " يوم", "باقي " & DateDiff(Today(), ThisItem.hse_duedate, TimeUnit.Days) & " يوم")
// lblADue.Color      If(ThisItem.hse_duedate < Today(), gvColorDanger, gvColorMuted)

// btnAOpen.OnSelect
Set(gvSelectedAction, ThisItem);
EditForm(frmAction);
Navigate(scrActionEdit, ScreenTransition.CoverRight)

// ============================================================
// Screen: scrActionEdit  (تنفيذ الإجراء)
// ============================================================

// ---------- frmAction.DataSource ----------
hse_correctiveactions

// ---------- frmAction.Item ----------
gvSelectedAction

// ---------- frmAction.DefaultMode ----------
FormMode.Edit

// ---------- frmAction.OnSuccess ----------
// The owner marks the action Completed, then a date is stamped and the closure
// approval flow picks it up. Without the stamp, "days to close" cannot be measured.
If(
    frmAction.LastSubmit.hse_status.Value = "Completed" && IsBlank(frmAction.LastSubmit.hse_completedon),
    Patch(hse_correctiveactions, frmAction.LastSubmit, {hse_completedon: Now()})
);
Notify("تم حفظ الإجراء. لو حالته Completed، بيتبعت للمراجعة والتأكيد.", NotificationType.Success, 6000);
Back()

// ---------- frmAction.OnFailure ----------
Notify("الحفظ فشل: " & frmAction.Error, NotificationType.Error, 8000)

// ---------- Data cards on frmAction ----------
// hse_status          ComboBox, Items = Choices([@hse_correctiveactions].hse_status)
// hse_completionnotes Multiline text, Height = 200
// hse_evidence        File card -> Attachments control, MaxAttachments = 3, MaxAttachmentSize = 5
// hse_completedon     DatePicker, hidden, DefaultDate = Now()

// ---------- btnActionSave.DisplayMode ----------
If(frmAction.Valid, DisplayMode.Edit, DisplayMode.Disabled)

// ---------- btnActionSave.OnSelect ----------
SubmitForm(frmAction)

// ---------- lblActionIncident.Text ----------
gvSelectedAction.hse_incident.hse_number & " — " & gvSelectedAction.hse_incident.hse_title
