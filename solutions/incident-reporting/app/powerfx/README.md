# Power Fx files

One file per screen, plus one for `App.OnStart` and one for shared values.

Each file lists **control property = formula**, in the order the build guide asks you to set them. The control names (`frmReport`, `galMyReports`, `cmbSite`, …) are the names the guide tells you to give those controls, so a formula that says `galMyReports.Selected` will resolve as long as you named the gallery `galMyReports`.

Nothing here has been run. Every function used exists in Microsoft's Power Fx reference (links in `../../reference/VERIFICATION.md`), but the formulas have not been compiled by a real Power Apps studio, so expect to fix a small number of type or name errors on first paste. The build guide tells you what each error means.

Rules the files follow:

- Column names are exactly the schema names from `../../data/SCHEMA.md`.
- Choice columns are always read and written through `.Value`, and written as `{Value: "Text"}`.
- No `Collect`, no local collections, no `SaveData`. Everything reads and writes Dataverse directly, because a beginner debugging a collection inside a collection is where these projects die.
