// ============================================================
// risk-matrix.fx
// Likelihood (1-5) x Severity (1-5) = score (1-25) -> rating
// Canvas app formulas for the hse_hazard table.
// Control names below are examples; match them to your screen.
// ============================================================

// 1) Score: run this in the OnChange of both dropdowns
Set(
    varScore,
    Value(cmbLikelihood.Selected.Value) * Value(cmbSeverity.Selected.Value)
);

// 2) Rating from the score (the bands are the ones documented in
//    use-cases/03-risk-assessment-jsa - change them only if you
//    change the written procedure too)
Set(
    varRating,
    If(
        varScore >= 16, "Unacceptable",
        varScore >= 10, "High",
        varScore >= 5,  "Medium",
        "Low"
    )
);

// 3) Colour for the rating label
Set(
    varRatingColour,
    Switch(
        varRating,
        "Unacceptable", Color.Red,
        "High",         Color.Orange,
        "Medium",       Color.Gold,
        Color.Green
    )
);

// 4) Residual score after controls are in place
Set(
    varResidualScore,
    Value(cmbResidualLikelihood.Selected.Value) * Value(cmbResidualSeverity.Selected.Value)
);

// 5) Warn when a high risk is controlled only by PPE,
//    the weakest level of the hierarchy of controls
Set(
    varControlWarning,
    If(
        cmbControlLevel.Selected.Value = "PPE" && varScore >= 10,
        "High risk controlled only by PPE. Add an engineering or substitution control first.",
        ""
    )
);

// 6) Save the hazard (choice columns take the selected option set record)
Patch(
    hse_hazards,
    Defaults(hse_hazards),
    {
        hse_description: txtHazardDescription.Text,
        hse_likelihood: cmbLikelihood.Selected,
        hse_severity: cmbSeverity.Selected,
        hse_controllevel: cmbControlLevel.Selected,
        hse_controls: txtControls.Text,
        hse_residuallikelihood: cmbResidualLikelihood.Selected,
        hse_residualseverity: cmbResidualSeverity.Selected,
        hse_riskassessment: varAssessment
    }
);

// NOTE ON CHOICE COLUMNS
// In a canvas app a Dataverse choice column is bound to an option set
// record. Set the dropdown's Items to the choice for that column (the
// option set appears in your environment under a name like
// "Severity (hse_hazard)") and assign Selected. Confirm the exact name
// in your own environment before you copy this into a screen.
