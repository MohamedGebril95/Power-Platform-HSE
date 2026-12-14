// ============================================================
// near-miss-form.fx
// One-screen report form for hse_incident.
// Assumed controls: txtDescription, cmbType, cmbSite, imgPhoto,
// btnSubmit, lblReference
// ============================================================

// 1) Validate before anything is written
Set(
    varValid,
    !IsBlank(Trim(txtDescription.Text)) && !IsBlank(cmbType.Selected.Value) && !IsBlank(cmbSite.Selected.Value)
);

// 2) Submit (btnSubmit.OnSelect)
If(
    varValid,
    Patch(
        hse_incidents,
        Defaults(hse_incidents),
        {
            hse_description: Trim(txtDescription.Text),
            hse_type: cmbType.Selected,
            hse_site: cmbSite.Selected,
            hse_occurredon: Now(),
            hse_reportedon: Now(),
            hse_latitude: Location.Latitude,
            hse_longitude: Location.Longitude,
            hse_photo: imgPhoto.Image
        }
    );
    Notify("Report sent. Thank you.", NotificationType.Success);
    Reset(txtDescription);
    Reset(cmbType);
    Navigate(scrHome),
    Notify("Add a short description, the type and the site before submitting.", NotificationType.Warning)
);

// 3) A person's own reports (gallery Items)
//    Filter on the creator so nobody sees another worker's report
//    before the HSE team reviews it.
SortByColumns(
    Filter(hse_incidents, hse_createdby = User().Email),
    "hse_reportedon",
    SortOrder.Descending
);

// 4) Show how long a report has been open (gallery label)
Switch(
    true,
    !IsBlank(ThisItem.hse_closedon), "Closed",
    DateDiff(ThisItem.hse_reportedon, Now(), Days) > 7, "Open " & DateDiff(ThisItem.hse_reportedon, Now(), Days) & " days",
    "Open"
);

// 5) Location permission
//    Location.Latitude returns blank until the user allows location.
//    Never block the report on it: a report without a location is far
//    better than no report.
