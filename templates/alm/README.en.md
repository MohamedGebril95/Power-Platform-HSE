# ALM: ready pipeline files

[العربية](README.md) | [English](README.en.md)

| File | Platform |
|---|---|
| `github-actions/export-and-deploy.yml` | GitHub Actions, using `microsoft/powerplatform-actions` (MIT) |
| `azure-pipelines/export-deploy.yml` | Azure DevOps, using Power Platform Build Tools (MIT) |

## What both files do

1. Export the **unmanaged** solution from the development environment.
2. Unpack it to text files and keep them in Git, so two versions can be compared.
3. Pack a **managed** solution and import it into the test environment.
4. Publish customisations.

## What was verified in these files

Action and input names were **checked against the two repositories' own source** on 14 December 2026, not from an article or from memory:

- `powerplatform-actions`: actions `actions-install`, `who-am-i`, `export-solution`, `unpack-solution`, `pack-solution`, `import-solution`, `publish-solution`, and inputs `environment-url`, `app-id`, `client-secret`, `tenant-id`, `solution-name`, `solution-output-file`, `managed`, `solution-file`, `solution-folder`, `solution-type`, `force-overwrite`, `publish-changes`. The reference used is `@v1` (latest tag in the repository is v1.9.2).
- `powerplatform-build-tools`: tasks `PowerPlatformToolInstaller`, `PowerPlatformWhoAmi`, `PowerPlatformExportSolution`, `PowerPlatformUnpackSolution`, `PowerPlatformPackSolution`, `PowerPlatformImportSolution`, `PowerPlatformPublishCustomizations`, and inputs `SolutionName`, `SolutionOutputFile`, `Managed`, `OverwriteLocalSolution`, `SolutionInputFile`, `SolutionTargetFolder`, `SolutionType`, `OverwriteFiles`, `SolutionSourceFolder`, `OverwriteUnmanagedCustomizations`, `PublishCustomizationChanges`.

## Before you run it

1. **A service principal:** create an app registration in Entra and give it permission on the environments. Never put its secret in the repository: use GitHub Secrets or an Azure DevOps service connection.
2. **One stable solution name:** replace `HSEIncidents` with yours.
3. **Start with export only.** Run the export for a couple of weeks and check that the files landing in Git make sense, then add deployment.
4. **Try it on a test environment.** The first import does not belong in production.

## What these files deliberately do not include

- **No production approval gate.** The template stops at test. Production needs a human approval, which is a setting in GitHub Environments or Azure DevOps Environments, not code.
- **No automated tests.** These templates move a solution; they do not prove it works. For that: `power-platform-playwright-samples` (MIT).
- **No automatic versioning.** Add `PowerPlatformSetSolutionVersion` or `set-online-solution-version` if you need automatic version numbers.
