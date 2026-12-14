# ALM: ملفات pipeline جاهزة

[العربية](README.md) | [English](README.en.md)

| الملف | لمنصة إيه |
|---|---|
| `github-actions/export-and-deploy.yml` | GitHub Actions، باستخدام `microsoft/powerplatform-actions` (MIT) |
| `azure-pipelines/export-deploy.yml` | Azure DevOps، باستخدام Power Platform Build Tools (MIT) |

## إيه اللي بيحصل في الملفين

1. تصدير الحل **غير المُدار** من بيئة التطوير.
2. فك الحل لملفات نصية، وحفظها على Git (عشان تشوف الفرق بين نسختين).
3. تحزيم الحل **مُدار** ورفعه على بيئة الاختبار.
4. نشر التخصيصات (publish customizations).

## التحقق اللي اتعمل على الملفات دي

أسماء الأكشنات والمدخلات **متحققة من كود المستودعين نفسهم** يوم 14 ديسمبر 2026، مش من مقال ولا من الذاكرة:

- `powerplatform-actions`: الأكشنات `actions-install`، `who-am-i`، `export-solution`، `unpack-solution`، `pack-solution`، `import-solution`، `publish-solution`، والمدخلات `environment-url`، `app-id`، `client-secret`، `tenant-id`، `solution-name`، `solution-output-file`، `managed`، `solution-file`، `solution-folder`، `solution-type`، `force-overwrite`، `publish-changes`. الإصدار المستخدم `@v1` (أحدث وسم في المستودع v1.9.2).
- `powerplatform-build-tools`: المهام `PowerPlatformToolInstaller`، `PowerPlatformWhoAmi`، `PowerPlatformExportSolution`، `PowerPlatformUnpackSolution`، `PowerPlatformPackSolution`، `PowerPlatformImportSolution`، `PowerPlatformPublishCustomizations`، والمدخلات `SolutionName`، `SolutionOutputFile`، `Managed`، `OverwriteLocalSolution`، `SolutionInputFile`، `SolutionTargetFolder`، `SolutionType`، `OverwriteFiles`، `SolutionSourceFolder`، `OverwriteUnmanagedCustomizations`، `PublishCustomizationChanges`.

## قبل التشغيل

1. **حساب خدمة (service principal):** اعمل App registration في Entra، وادّيه صلاحية على البيئات. متحطش الـ secret في المستودع: GitHub Secrets أو Azure DevOps service connection.
2. **حل باسم واحد ثابت:** غيّر `HSEIncidents` لاسم الحل عندك.
3. **ابدأ بالتصدير بس.** شغّل الـ export أسبوعين، واتأكد إن الملفات اللي بتتحفظ على Git منطقية، وبعدها ضيف النشر.
4. **جرّب على بيئة اختبار.** أول تشغيل للـ import مش مكانه الإنتاج.

## اللي مش في الملفات (بصراحة)

- **مفيش بوابة موافقة على الإنتاج.** القالب بيوصل لحد الاختبار. النشر للإنتاج محتاج موافقة بشرية، وده إعداد في GitHub Environments أو Azure DevOps Environments، مش كود.
- **مفيش اختبار آلي.** القوالب دي بتنقل الحل، مش بتتحقق إنه شغال. للتحقق: `power-platform-playwright-samples` (MIT).
- **مفيش إدارة نسخ (versioning) تلقائية.** تقدر تضيف `PowerPlatformSetSolutionVersion` أو `set-online-solution-version` لو محتاج ترقيم تلقائي.
