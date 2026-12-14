# ALM and pipelines: moving a solution between environments

[العربية](README.md) | [English](README.en.md)

**Why this matters for HSE:** a safety solution changes every week (a new column, a new incident type, a new metric), and nobody wants to edit production by hand. ALM forces change down one path: development → test → production, with a record of what changed.

---

## 1. The open-source tools

### microsoft/powerplatform-actions — MIT — 310★ — last update 2026-12-10
GitHub Actions to export a solution, unpack it to files, and import it into another environment. Actions verified from the repository itself: `who-am-i`, `export-solution`, `unpack-solution`, `pack-solution`, `import-solution`, `publish-solution`, `deploy-package`, `check-solution`, `branch-solution`, `actions-install`, `export-data`, `import-data`, `set-online-solution-version`.
Ready template: `../../templates/alm/github-actions/export-and-deploy.yml`.
https://github.com/microsoft/powerplatform-actions

### microsoft/powerplatform-build-tools — MIT — 314★ — last update 2026-12-14
The same for **Azure DevOps**. Tasks verified from the repository source: `PowerPlatformToolInstaller`, `PowerPlatformWhoAmi`, `PowerPlatformExportSolution`, `PowerPlatformImportSolution`, `PowerPlatformPackSolution`, `PowerPlatformDeployPackage`, `PowerPlatformPublishCustomizations`, `PowerPlatformSetSolutionVersion`, `PowerPlatformChecker`, `PowerPlatformSetConnectionVariables`, `PowerPlatformExportData`, `PowerPlatformImportData`.
Ready template: `../../templates/alm/azure-pipelines/export-deploy.yml`.
https://github.com/microsoft/powerplatform-build-tools

### microsoft/powerplatform-vscode — MIT — 282★ — last update 2026-12-11
A VS Code extension with the pac CLI built in, so you can work on and export a solution without the browser. Useful when you handle more than one project.
https://github.com/microsoft/powerplatform-vscode

### microsoft/powerplatform-cli-wrapper — MIT — 30★ — last update 2026-12-13
A Node.js wrapper around pac CLI, to call platform commands from JS/TS scripts.
https://github.com/microsoft/powerplatform-cli-wrapper

### WaelHamze/xrm-ci-framework — MIT — 194★ — last update 2026-01-11
An older framework for building and deploying solutions. Still working and still used, but a new project should start with Microsoft's official tooling above.
https://github.com/WaelHamze/xrm-ci-framework

---

## 2. Something not open source but essential: pac CLI

**Power Platform CLI** (the `pac` command) is Microsoft's official tool for solutions and environments. It is **free but not open source**. The first three tools above wrap it.

Install:
```bash
dotnet tool install --global Microsoft.PowerApps.CLI.Tool
pac --version
```
Or use the VS Code extension (`powerplatform-vscode`), which ships it.

Commands you will actually use:
```bash
pac auth create --url https://your-env.crm.dynamics.com     # sign in to an environment
pac solution list                                          # solutions present
pac solution export --name HSEIncidents --path ./out --managed false
pac solution unpack --zipfile ./out/HSEIncidents.zip --folder ./src/HSEIncidents
pac solution pack   --zipfile ./out/HSEIncidents.zip --folder ./src/HSEIncidents --managed true
pac solution import --path ./out/HSEIncidents.zip --publish-changes
```

---

## 3. How we work on an HSE project

```
Development (Dev)  →  Git (solution unpacked as files)  →  Test  →  Production
```

1. The maker changes things in Dev and exports the solution.
2. The solution is unpacked to files and pushed to Git, so you can diff two versions.
3. The pipeline packs it as a managed solution and imports it into Test.
4. After approval, the same solution goes to Production.

**Field advice:** do these steps by hand once or twice before automating. A pipeline built before you understand the solution is a source of pain.

---

## 4. What needs a licence or permission

- Premium connectors used by the solution: every user needs a premium licence (see `../../docs/LICENSING-EN.md`).
- The service account the pipeline uses needs permission on the environments, and its credentials must never be stored in the repository. Keep them as secrets in GitHub or Azure DevOps.
