// ============================================================
// Screen: scrReport  (نموذج البلاغ)
// A form, not a Patch, because file upload only works inside a form.
// See the Attachments control limitations linked in ../APP.md.
// ============================================================

// ---------- scrReport.OnVisible ----------
// Ask for a location fix while this screen is open. Location updates drain battery,
// so it is switched off again in OnHidden.
Enable(Location);
NewForm(frmReport)

// ---------- scrReport.OnHidden ----------
Disable(Location)

// ---------- frmReport.DataSource ----------
hse_incidents

// ---------- frmReport.Item ----------
Defaults(hse_incidents)

// ---------- frmReport.DefaultMode ----------
FormMode.New

// ---------- frmReport.OnSuccess ----------
Set(gvLastReport, frmReport.LastSubmit);
Notify("تم إرسال البلاغ. الرقم: " & gvLastReport.hse_number, NotificationType.Success, 6000);
Navigate(scrThanks, ScreenTransition.Fade)

// ---------- frmReport.OnFailure ----------
Notify("البلاغ ما اترسلش: " & frmReport.Error, NotificationType.Error, 8000)

// ---------- btnSave.DisplayMode ----------
If(frmReport.Valid, DisplayMode.Edit, DisplayMode.Disabled)

// ---------- btnSave.OnSelect ----------
// The form enforces required columns; this check catches the case where a
// required card is hidden or empty in a way the form does not flag.
If(
    IsBlank(txtTitle.Text) || IsBlank(txtDescription.Text) || IsBlank(cmbSite.Selected.Value),
    Notify("قبل الإرسال: عنوان البلاغ، الوصف، والموقع مطلوبين.", NotificationType.Warning, 5000),
    SubmitForm(frmReport)
)

// ---------- btnCancel.OnSelect ----------
ResetForm(frmReport);
Back()

// ---------- btnLocation.OnSelect ----------
// Optional. If there is no fix, the report still submits without coordinates.
UpdateContext({locFix: Location});
If(
    IsBlank(locFix.Latitude),
    Notify("مفيش إشارة GPS دلوقتي. البلاغ بيتم عادي من غير إحداثيات.", NotificationType.Information, 4000),
    Notify("تم تسجيل موقعك التقريبي.", NotificationType.Success, 3000)
)

// ============================================================
// DATA CARDS (one per column). Set the properties listed on the card itself.
// Card labels are renamed to Arabic one by one; the column stays hse_xxx.
// ============================================================

// dcTitle        -> hse_title            Required = true
// dcType         -> hse_type             ComboBox, Items = Choices([@hse_incidents].hse_type)
// dcSeverity     -> hse_severity         ComboBox, Items = Choices([@hse_incidents].hse_severity)
// dcCategory     -> hse_category         ComboBox, Items = Choices([@hse_incidents].hse_category)
// dcSite         -> hse_site             ComboBox, Items = Filter(hse_sites, hse_isactive = true)
//                                        DisplayFields = ["hse_name"]
// dcArea         -> hse_area             Text input
// dcOccurredOn   -> hse_occurredon       DatePicker, DefaultDate = Now()
// dcDescription  -> hse_description      Multiline text input, Height = 220
// dcImmediate    -> hse_immediateaction  Multiline text input
// dcPersons      -> hse_personsaffected  Number input, Default = 0
// dcLostTime     -> hse_losttime         Toggle, Default = false
// dcDaysLost     -> hse_dayslost         Number input, Default = 0
// dcPhotos       -> hse_photos           File card -> the Attachments control appears here.
//                                        MaxAttachments = 4, MaxAttachmentSize = 5

// Hidden cards, set so the reporter never types who they are:
// hse_reporteremail  -> Default = gvUserEmail
// hse_reportername   -> Default = gvUserName
// hse_reportedon     -> DefaultDate = Now()
// hse_status         -> DefaultSelectedItems = {Value: "New"}
// hse_latitude       -> Default = locFix.Latitude
// hse_longitude      -> Default = locFix.Longitude

// ---------- scrThanks ----------
// lblThanks.Text
"وصل بلاغك. رقمه " & gvLastReport.hse_number & ". المشرف هيشوفه في نفس اللحظة."
// btnThanksHome.OnSelect
Navigate(scrHome, ScreenTransition.UnCoverRight)
