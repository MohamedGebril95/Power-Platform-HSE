# ALM والـ pipelines: نقل الحل من بيئة لبيئة

[العربية](README.md) | [English](README.en.md)

**ليه ده يهمك في HSE؟** لأن حل السلامة بيتم فيه تعديل كل أسبوع (حقل جديد، نوع حادث جديد، مؤشر جديد)، ومحدش عايز يعدّل على بيئة الإنتاج بإيده. الـ ALM بيخلي التغيير يمشي في طريق واحد: تطوير → اختبار → إنتاج، وبأثر باقي (تاريخ التغيير).

---

## 1. الأدوات المفتوحة المصدر

### microsoft/powerplatform-actions — MIT — 310★ — آخر تحديث 2026-12-10
GitHub Actions جاهزة لتصدير الحل من بيئة، وفكّه لملفات، ورفعه على بيئة تانية. أكشنات متحققة من المستودع نفسه: `who-am-i`، `export-solution`، `unpack-solution`، `pack-solution`، `import-solution`، `publish-solution`، `deploy-package`، `check-solution`، `branch-solution`، `actions-install`، `export-data`، `import-data`، `set-online-solution-version`.
قالب جاهز: `../../templates/alm/github-actions/export-and-deploy.yml`.
الرابط: https://github.com/microsoft/powerplatform-actions

### microsoft/powerplatform-build-tools — MIT — 314★ — آخر تحديث 2026-12-14
نفس الفكرة لـ **Azure DevOps**. مهام متحققة من كود المستودع: `PowerPlatformToolInstaller`، `PowerPlatformWhoAmi`، `PowerPlatformExportSolution`، `PowerPlatformImportSolution`، `PowerPlatformPackSolution`، `PowerPlatformDeployPackage`، `PowerPlatformPublishCustomizations`، `PowerPlatformSetSolutionVersion`، `PowerPlatformChecker`، `PowerPlatformSetConnectionVariables`، `PowerPlatformExportData`، `PowerPlatformImportData`.
قالب جاهز: `../../templates/alm/azure-pipelines/export-deploy.yml`.
الرابط: https://github.com/microsoft/powerplatform-build-tools

### microsoft/powerplatform-vscode — MIT — 282★ — آخر تحديث 2026-12-11
إضافة VS Code فيها الـ pac CLI جاهز، وتقدر تعمل بيها الحل وتصدّره من غير ما تفتح المتصفح. مفيدة لو المطوّر بيشتغل على أكتر من مشروع.
الرابط: https://github.com/microsoft/powerplatform-vscode

### microsoft/powerplatform-cli-wrapper — MIT — 30★ — آخر تحديث 2026-12-13
غلاف Node.js حوالين pac CLI، عشان تنادي أوامر المنصة من سكربت JS/TS.
الرابط: https://github.com/microsoft/powerplatform-cli-wrapper

### WaelHamze/xrm-ci-framework — MIT — 194★ — آخر تحديث 2026-01-11
إطار أقدم لبناء ونشر الحلول. لسه شغال ومستخدم، لكن لو بتبدأ جديد استخدم أدوات مايكروسوفت الرسمية فوق.
الرابط: https://github.com/WaelHamze/xrm-ci-framework

---

## 2. حاجة مش مفتوحة المصدر بس مهمة: pac CLI

**Power Platform CLI** (اسم الأمر `pac`) أداة مايكروسوفت الرسمية لإدارة الحلول والبيئات. **مجانية، لكن مش مفتوحة المصدر.** الأدوات التلاتة الأولى فوق بتلف حواليها.

التثبيت:
```bash
dotnet tool install --global Microsoft.PowerApps.CLI.Tool
pac --version
```
أو من إضافة VS Code (`powerplatform-vscode`) اللي بتيجي بيها جاهزة.

أوامر بتحتاجها فعلاً:
```bash
pac auth create --url https://your-env.crm.dynamics.com     # تسجيل الدخول لبيئة
pac solution list                                          # الحلول الموجودة
pac solution export --name HSEIncidents --path ./out --managed false
pac solution unpack --zipfile ./out/HSEIncidents.zip --folder ./src/HSEIncidents
pac solution pack   --zipfile ./out/HSEIncidents.zip --folder ./src/HSEIncidents --managed true
pac solution import --path ./out/HSEIncidents.zip --publish-changes
```

---

## 3. الشكل اللي بنشتغل بيه في مشروع HSE

```
بيئة التطوير (Dev)  →  Git (الحل مفكوك كملفات)  →  بيئة الاختبار (Test)  →  بيئة الإنتاج (Prod)
```

1. المطوّر بيعمل التعديل في بيئة Dev، وبيصدّر الحل.
2. الحل بيتفكك لملفات (unpack) وبيترفع على Git، فتقدر تشوف الفرق (diff) بين نسختين.
3. الـ pipeline بياخد الملفات، بيحزمها حل مُدار (managed)، وبيرفعها على Test.
4. بعد الموافقة، نفس الحل بيروح Prod.

**نصيحة من الواقع:** ابدأ بالخطوات دي يدويًا مرة أو مرتين، وبعدها أتمتها. الـ pipeline قبل ما تفهم الحل نفسه بيبقى مصدر وجع.

---

## 4. اللي محتاج ترخيص أو صلاحية

- الكونكتورز المميزة اللي الحل بيستخدمها: كل مستخدم محتاج ترخيص Premium (شوف `../../docs/LICENSING-AR.md`).
- حساب الخدمة اللي الـ pipeline بيستخدمه لازم يكون ليه صلاحية على البيئات، ومتخزّنش بياناته في المستودع. خزّنها كـ secret في GitHub أو Azure DevOps.
