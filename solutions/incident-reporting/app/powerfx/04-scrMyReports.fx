// ============================================================
// Screen: scrMyReports  (بلاغاتي)
// ============================================================

// ---------- galMyReports.Items ----------
SortByColumns(
    Filter(hse_incidents, hse_reporteremail = gvUserEmail),
    "hse_reportedon",
    SortOrder.Descending
)

// ---------- galMyReports.TemplateSize ----------
150

// ---------- Inside the gallery template ----------
// lblRowTitle.Text
ThisItem.hse_title

// lblRowMeta.Text
ThisItem.hse_number & " · " & Text(ThisItem.hse_occurredon, "dd/mm/yyyy")

// lblRowSite.Text
ThisItem.hse_site.hse_name

// lblRowStatus.Text
ThisItem.hse_status.Value

// shpRowStatus.Fill
Switch(ThisItem.hse_status.Value,
    "New", gvColorDanger,
    "Triage", gvColorWarn,
    "Investigating", gvColorInfo,
    "Actions open", gvColorWarn,
    "Awaiting verification", RGBA(94, 53, 177, 1),
    "Closed", gvColorOk,
    "Rejected", gvColorMuted,
    gvColorMuted)

// lblRowAge.Text
// DateDiff is available in current Power Fx. If your studio does not recognise it,
// replace with: RoundDown(Now() - ThisItem.hse_reportedon, 0) & " يوم"
DateDiff(ThisItem.hse_reportedon, Now(), TimeUnit.Days) & " يوم"

// btnRowOpen.OnSelect  (a button, or the whole template's OnSelect)
Set(gvSelectedIncident, ThisItem);
Navigate(scrDetail, ScreenTransition.CoverRight)

// ---------- btnRefresh.OnSelect ----------
Refresh(hse_incidents);
Notify("تم التحديث.", NotificationType.Success, 2000)

// ---------- lblEmpty.Visible ----------
CountRows(galMyReports.AllItems) = 0

// ---------- lblEmpty.Text ----------
"لسه مبعتش أي بلاغ. من شاشة البداية اضغط «بلاغ جديد»."
