// ============================================================
// corrective-action-tracking.fx
// Overdue logic, escalation and closure verification for hse_action
// ============================================================

// 1) Days overdue (negative means still ahead of the due date)
Set(varDaysOverdue, DateDiff(ThisItem.hse_duedate, Today(), Days));

// 2) Status text for a gallery
Switch(
    true,
    !IsBlank(ThisItem.hse_closedon), "Closed",
    varDaysOverdue > 0,              "Overdue by " & varDaysOverdue & " days",
    varDaysOverdue >= -7,            "Due within a week",
    "Open"
);

// 3) Escalation flag: overdue and nobody verified it yet
Set(
    varEscalate,
    IsBlank(ThisItem.hse_closedon) && varDaysOverdue > 0
);

// 4) Closing an action needs evidence AND a verifier.
//    "Done" from the owner is not "closed".
If(
    IsBlank(Trim(txtEvidence.Text)) || IsBlank(cmbVerifiedBy.Selected.Value),
    Notify("Closing needs written evidence and a named verifier.", NotificationType.Error),
    Patch(
        hse_actions,
        ThisItem,
        {
            hse_evidence: Trim(txtEvidence.Text),
            hse_verifiedby: cmbVerifiedBy.Selected,
            hse_verifiedon: Today(),
            hse_closedon: Today()
        }
    );
    Notify("Action closed and verified.", NotificationType.Success)
);

// 5) Effectiveness check: did the same problem come back at the same
//    site within 90 days of closure? If yes, the action was not effective.
Set(
    varRepeatCount,
    CountRows(
        Filter(
            hse_incidents,
            hse_site = ThisItem.hse_site &&
            hse_occurredon > DateAdd(ThisItem.hse_closedon, -90, Days)
        )
    )
);

// 6) Dashboard counts (put these on the home screen)
Set(varOpenActions, CountRows(Filter(hse_actions, IsBlank(hse_closedon))));
Set(varOverdueActions, CountRows(Filter(hse_actions, IsBlank(hse_closedon) && hse_duedate < Today())));

// DELEGATION NOTE
// Power Fx warns when a formula cannot be sent to the server. On large
// tables (tens of thousands of rows) Filter() on some columns stops
// delegating and only searches the first rows loaded. Check the blue
// warning dot in the formula bar before you trust a count.
