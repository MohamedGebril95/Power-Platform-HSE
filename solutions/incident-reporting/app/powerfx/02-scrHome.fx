// ============================================================
// Screen: scrHome  (شاشة البداية)
// ============================================================

// ---------- scrHome.OnVisible ----------
// Counts refresh every time the user lands here. If the app warns about
// delegation, read the delegation note in ../APP.md before changing anything.
Set(gvMyReportCount,
    CountRows(Filter(hse_incidents, hse_reporteremail = gvUserEmail)));
Set(gvNewReportCount,
    CountRows(Filter(hse_incidents, hse_status.Value = "New")));
Set(gvMyActionCount,
    CountRows(Filter(hse_correctiveactions,
        hse_owneremail = gvUserEmail,
        hse_status.Value <> "Verified closed",
        hse_status.Value <> "Cancelled")));

// ---------- lblHello.Text ----------
"أهلاً " & gvUserName

// ---------- lblRole.Text ----------
Switch(gvRole,
    "Supervisor", "مشرف موقع",
    "HSE officer", "مسؤول سلامة",
    "Manager", "مدير",
    "Reporter", "مبلّغ",
    "مبلّغ")

// ---------- lblHint.Text ----------
// One line that tells the person what this app is for, in their language.
"بلّغ عن حادث أو near miss في دقيقة. مفيش حد هيعاقبك على بلاغ."

// ---------- btnNewReport.OnSelect ----------
NewForm(frmReport);
Navigate(scrReport, ScreenTransition.CoverRight)

// ---------- btnNewReport.Text ----------
"بلاغ جديد"

// ---------- btnMyReports.OnSelect ----------
Navigate(scrMyReports, ScreenTransition.CoverRight)

// ---------- btnMyReports.Text ----------
"بلاغاتي (" & gvMyReportCount & ")"

// ---------- btnTriage.Visible ----------
gvIsSupervisor

// ---------- btnTriage.OnSelect ----------
Navigate(scrTriage, ScreenTransition.CoverRight)

// ---------- btnTriage.Text ----------
"مراجعة البلاغات الجديدة (" & gvNewReportCount & ")"

// ---------- btnMyActions.OnSelect ----------
Navigate(scrMyActions, ScreenTransition.CoverRight)

// ---------- btnMyActions.Text ----------
"إجراءاتي (" & gvMyActionCount & ")"

// ---------- btnHelp.OnSelect ----------
// Tells the reporter what happens after they submit, so the app is not a black hole.
Notify("بلاغك بيروح للمشرف في نفس اللحظة. لو الحادث بليغ، مسؤول السلامة بيوصله إشعار فوري.", NotificationType.Information, 6000)
