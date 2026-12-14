# Power Platform في السلامة والصحة المهنية

[العربية](README.md) | [English](README.en.md)

مستودع فيه الأدوات المفتوحة المصدر والقوالب الجاهزة اللي بتلف حوالين **Microsoft Power Platform** (Power Apps، Power Automate، Power BI، Copilot Studio)، وإزاي تستخدمها في شغل **السلامة والصحة المهنية (HSE)**: تسجيل الحوادث والـ near miss، التفتيشات والمراجعات، تقييم المخاطر و JSA، تصاريح العمل، متابعة الإجراءات التصحيحية، سجلات التدريب والكفاءة، ولوحات مؤشرات السلامة.

## لمين المستودع ده

- **مسؤول سلامة أو مشرف موقع أو مهندس HSE** شغله لسه في إكسيل وأوراق، وعايز نظام شغال على Power Platform.
- **أي حد اتكلف يبني نظام حوادث أو تفتيشات أو تصاريح** على Power Platform، ومحتاج يبدأ من مخطط وقوالب جاهزة مش من صفحة بيضا.
- **مبتدئ خالص** في المجالين، عايز يفهم إيه اللي بيتبني فعلاً قبل ما يفتح أي أداة.

## هتلاقي إيه

- **7 سيناريوهات HSE** بالتفصيل: كل واحد فيه شكل البناء على Power Platform، والجداول المطلوبة، والأدوات المفتوحة اللي بتساعد.
- **مخطط Dataverse لـ 16 جدول** جاهز كـ CSV، تبدأ بيه على طول.
- **قوالب**: معادلات Power Fx، تعبيرات Power Automate، مقاييس DAX وثيم Power BI، ملفات GitHub Actions و Azure Pipelines، وشيك ليست تفتيش وتصريح عمل و JSA.
- **جدول بالأدوات المفتوحة المصدر** اللي حوالين المنصة، برخصها وآخر تحديث ليها.
- **قائمة صريحة باللي بفلوس**، عشان متبنيش خطة على حاجة فاكرها مجانية وهي مش كده.

## ابدأ من حل كامل

لو عايز حاجة تشتغل من أوله لآخره بدل قوالب متفرقة، فيه حل كامل في [`solutions/incident-reporting/`](solutions/incident-reporting/README.md): 6 جداول Dataverse، تطبيق canvas بثمان شاشات، 4 مسارات Power Automate، لوحة Power BI بمقاييسها، ودليل بناء بالعربي والإنجليزي. مكتوب لمبتدئ، وكل ادعاء تقني فيه مربوط بتوثيق مايكروسوفت في [`reference/VERIFICATION.md`](solutions/incident-reporting/reference/VERIFICATION.md).

## إزاي تستخدمه (3 خطوات)

1. **اعمل حساب تجريبي مجاني.** الطريق المجاني دلوقتي هو **تجربة Power Apps لمدة 30 يوم**: بتديك Dataverse وكونكتورات Premium وPower Automate. (حساب Developer Plan كان بيعمل بيئة تطوير تلقائياً، وده **اتوقف من 15 نوفمبر 2026**، والبيئات القديمة بتتعلّق من 15 ديسمبر 2026 — التفاصيل في [`solutions/incident-reporting/guides/ENVIRONMENT-AND-COSTS-AR.md`](solutions/incident-reporting/guides/ENVIRONMENT-AND-COSTS-AR.md).)
2. **اقرأ السيناريو اللي يشبه شغلك** في `use-cases/`، وشوف جدول البيانات اللي محتاجه.
3. **ابدأ من `templates/`:** مخطط الجداول الأول، وبعده التطبيق، وبعده الأتمتة، وبعده لوحة المؤشرات.

لو أول مرة تسمع عن GitHub أو Power Platform خالص، ابدأ من [`docs/BEGINNER-GUIDE-AR.md`](docs/BEGINNER-GUIDE-AR.md).

> ### اقرأ ده قبل ما تستخدم أي قالب
>
> **القوالب هنا (Power Fx و DAX و Power Automate وملفات الـ pipelines) مكتوبة ومراجعة سطر بسطر، بس عمرها ما اتشغلت على بيئة Power Platform حقيقية.** اعتبرها نقطة بداية تختبرها بنفسك في بيئة تجريبية، مش كود جاهز للإنتاج.
>
> ولو جربت قالب على بيئة حقيقية، سواء اشتغل أو ما اشتغلش، افتح Issue وقول إيه اللي حصل. التجربة دي أنفع حاجة تقدمها للمستودع دلوقتي.

آخر تحقق من كل رابط ورخصة وآخر تحديث: **14 ديسمبر 2026**، من GitHub API مباشرةً.

**اتفاقية التسمية:** كل مستند عربي جنبه نسخة إنجليزية. في `docs/` الأسماء بالشكل `NAME-AR.md` و `NAME-EN.md`، وفي باقي المجلدات `NAME.md` و `NAME.en.md`. الملفات اللي مش لغة (`.csv`، `.fx`، `.json`، `.yml`، `.dax`) مش محتاجة نسختين.

**الترخيص:** اللي مكتوب هنا تحت رخصة [MIT](LICENSE)، وكل أداة خارجية بترخيصها المكتوب جنبها. المساهمة مفتوحة للكل، والخطوات في [`CONTRIBUTING.md`](CONTRIBUTING.md).

---

## الحقيقة عن الرخص (اقرأ ده الأول)

**Power Platform نفسها مش مفتوحة المصدر.** دي منصة مايكروسوفت تجارية، والاستخدام الجدي فيها بيحتاج ترخيص مدفوع. اللي مفتوح المصدر هو الأدوات والمكتبات والقوالب اللي حوالين المنصة. المستودع ده بيفصل بينهم بصراحة، ومفيش ولا حاجة مدفوعة مكتوب عليها مجانية.

| الفئة | يعني إيه | أمثلة هنا |
|---|---|---|
| **مفتوح المصدر** | كود متاح برخصة معترف بها (MIT / GPL / AGPL / Ms-RL) وتقدر تقراه وتعدّل فيه | `powerplatform-actions` (MIT)، `XrmToolBox` (GPL-3.0)، `pbi-tools` (AGPL-3.0) |
| **مجاني لكن مقفول المصدر** | بتستخدمه ببلاش، بس الكود مش متاح | Power Platform Developer Plan، Power Platform CLI (pac)، Power BI Desktop |
| **مدفوع** | لازم ترخيص أو اشتراك أو كريدت | Power Apps Premium، Power Automate Premium، Power BI Pro، Copilot Studio، مواصفة ISO 45001 |

أرقام الأسعار بتتغير. اللي متأكد منه يوم **14 ديسمبر 2026** من صفحات مايكروسوفت نفسها:

- **Power Apps Premium**: 20 دولار لكل مستخدم في الشهر (بدفع سنوي). وفيه سعر 12 دولار لو بتشتري 2000 مقعد على الأقل.
- **Power Apps per app**: مايكروسوفت وقفت بيعه للعملاء الجدد من **2 يناير 2026** في بعض قنوات الشراء. لو شفت مقالات قديمة بتقول إنه أرخص حل، خد بالك إن ده اتغيّر.
- **Power BI Pro**: 14 دولار لكل مستخدم في الشهر. **Power BI Premium Per User**: 24 دولار. الحساب المجاني موجود بس مش بيعمل مشاركة تقارير.
- **Power Automate Premium**: هو اللي بيفتح الـ premium connectors. وفيه تراخيص Process للأتمتة اللي بتشتغل من غير مستخدم.
- **Copilot Studio**: بيشتغل بنظام كريدت (Copilot Credits) بيتستهلك مع استخدام البوت.

التفاصيل الكاملة والروابط الرسمية في [`docs/LICENSING-AR.md`](docs/LICENSING-AR.md).

### الكونكتورز: مش كلها مجانية

ده أهم فرق بيوقّع مشاريع HSE في نص الطريق. كل كونكتور في التوثيق الرسمي مكتوب جنبه Standard ولا Premium. اللي متحقق منه هنا:

| الكونكتور | التصنيف | يهمك ليه في HSE |
|---|---|---|
| Approvals | **Standard** | موافقات تصاريح العمل والإجراءات |
| SharePoint | **Standard** | مرفقات الحوادث والتفتيشات |
| Microsoft Forms | **Standard** | نماذج استقبال البلاغات |
| Planner | **Standard** | متابعة المهام التصحيحية |
| **SQL Server** | **Premium** | لو البيانات أو التقارير في قاعدة SQL موجودة عندك |
| **Dataverse** | جوه ترخيص Power Apps Premium | قاعدة البيانات الأساسية للحل |

القاعدة: قبل ما تعِد stakeholder بحل، افتح صفحة الكونكتور على `learn.microsoft.com/en-us/connectors/` وشوف مكتوب Standard ولا Premium.

---

## إيه اللي جوه المستودع

| المجلد | فيه إيه |
|---|---|
| `tooling/` | الأدوات المفتوحة المصدر مقسمة بالتخصص: ALM والـ pipelines، التطبيقات و Dataverse، Power BI، Copilot Studio، XrmToolBox |
| `use-cases/` | 7 سيناريوهات HSE حقيقية: كل واحد فيه شكل البناء على Power Platform، والجداول المطلوبة، والأدوات المفتوحة اللي تساعد |
| `templates/` | قوالب تبدأ بيها في بيئة تجريبية: مخطط Dataverse (CSV)، معادلات Power Fx، تعبيرات Power Automate، ثيم Power BI ومقاييس DAX، ملفات ALM جاهزة، شيك ليست تفتيش |
| `solutions/` | **حل كامل** لسيناريو واحد من أوله لآخره: تقرير الحوادث والـ near miss — جداول، تطبيق، مسارات أتمتة، لوحة مؤشرات، ودليل بناء |
| `docs/` | دليل المبتدئ من الصفر، وشرح الرخص بالتفصيل |
| `resources/` | مصادر مجانية للبيانات والمجتمع، وقائمة اللي مدفوع |

---

## الشكل العام لأي حل HSE على Power Platform

مهما كان السيناريو، البناء بيتكون من 5 طبقات. لو فهمت الخمسة دول، تقدر تبني أي حاجة في المجال:

1. **البيانات (Dataverse):** جداول الحوادث، التفتيشات، المخاطر، التصاريح، الإجراءات، التدريب. ده أساس كل حاجة، ولو اتظبط صح الباقي بيبقى سهل.
2. **الشاشة (Power Apps):** تطبيق للموبايل يستخدمه المشرف في الموقع (يصور، يحدد الموقع، يسجل ملاحظة)، وتطبيق model-driven للمكتب للمتابعة والتحليل.
3. **الأتمتة (Power Automate):** إشعار فوري للمسؤول لما يحصل حادث بليغ، موافقة على تصريح عمل، تذكير بالإجراءات اللي قرب ميعادها، تصعيد لو الإجراء اتأخر.
4. **التقارير (Power BI):** لوحة مؤشرات: معدل الحوادث المسجلة، الإجراءات المتأخرة، نسبة إغلاق التفتيشات، الأيام بدون إصابة مُعطِّلة.
5. **المساعد (Copilot Studio، اختياري ومدفوع):** بوت يجاوب العامل عن إجراءات السلامة أو يرشده لخطوات الإبلاغ.

---

## جدول سريع بكل الأدوات

كلها متحققة من GitHub يوم 14 ديسمبر 2026. النجمة (★) عدد stars وقت التحقق، و"آخر تحديث" آخر push.

| الأداة | الرخصة | ★ | آخر تحديث | بتعمل إيه |
|---|---|---|---|---|
| [microsoft/powerplatform-actions](https://github.com/microsoft/powerplatform-actions) | MIT | 310 | 2026-12-10 | GitHub Actions لتصدير ورفع الحلول (ALM) |
| [microsoft/powerplatform-build-tools](https://github.com/microsoft/powerplatform-build-tools) | MIT | 314 | 2026-12-14 | نفس الفكرة لـ Azure DevOps |
| [microsoft/powerplatform-vscode](https://github.com/microsoft/powerplatform-vscode) | MIT | 282 | 2026-12-11 | إضافة VS Code لإدارة الحلول والـ pac CLI |
| [microsoft/powerplatform-cli-wrapper](https://github.com/microsoft/powerplatform-cli-wrapper) | MIT | 30 | 2026-12-13 | غلاف Node.js حوالين pac CLI للسكربتات |
| [microsoft/Power-Fx](https://github.com/microsoft/Power-Fx) | MIT | 3362 | 2026-12-11 | محرك لغة Power Fx نفسه، مفتوح المصدر |
| [microsoft/PowerApps-Tooling](https://github.com/microsoft/PowerApps-Tooling) | MIT | 451 | 2026-11-30 | أدوات فك وتركيب ملفات `.msapp` |
| [microsoft/PowerPlatformConnectors](https://github.com/microsoft/PowerPlatformConnectors) | MIT | 1310 | 2026-12-11 | تعريفات الكونكتورز، وأساس الكونكتور المخصص |
| [microsoft/PowerApps-Samples](https://github.com/microsoft/PowerApps-Samples) | MIT | 2014 | 2026-10-29 | سامبلز رسمية، فيها أمثلة PCF و Dataverse |
| [microsoft/PowerPlatform-DataverseClient-Python](https://github.com/microsoft/PowerPlatform-DataverseClient-Python) | MIT | 64 | 2026-12-12 | SDK بايثون رسمي لـ Dataverse (لنقل وتحليل البيانات) |
| [microsoft/PowerPlatform-DataverseServiceClient](https://github.com/microsoft/PowerPlatform-DataverseServiceClient) | MIT | 316 | 2025-06-12 | SDK .NET لـ Dataverse |
| [microsoft/PowerPlatform-DataverseModelBuilder](https://github.com/microsoft/PowerPlatform-DataverseModelBuilder) | MIT | 24 | 2025-12-31 | توليد كلاسات من مخطط Dataverse |
| [microsoft/power-platform-playwright-samples](https://github.com/microsoft/power-platform-playwright-samples) | MIT | 47 | 2026-10-28 | اختبار آلي للتطبيقات بـ Playwright |
| [microsoft/CopilotStudioSamples](https://github.com/microsoft/CopilotStudioSamples) | MIT | 811 | 2026-12-12 | سامبلز Copilot Studio |
| [microsoft/powercat-creator-kit](https://github.com/microsoft/powercat-creator-kit) | MIT | 408 | 2025-03-10 | مكونات تصميم جاهزة لتطبيقات canvas |
| [microsoft/Power-CAT-Tools](https://github.com/microsoft/Power-CAT-Tools) | MIT | 111 | 2025-11-06 | أدوات فريق Power CAT مايكروسوفت |
| [pnp/powerplatform-samples](https://github.com/pnp/powerplatform-samples) | MIT | 462 | 2026-11-14 | معرض سامبلز المجتمع (PnP) |
| [microsoft/coe-starter-kit](https://github.com/microsoft/coe-starter-kit) | MIT | 947 | 2026-05-15 | أدوات حوكمة وإدارة بيئات (مؤرشف) |
| [WaelHamze/xrm-ci-framework](https://github.com/WaelHamze/xrm-ci-framework) | MIT | 194 | 2026-01-11 | أتمتة بناء ونشر (بديل أقدم) |
| [MscrmTools/XrmToolBox](https://github.com/MscrmTools/XrmToolBox) | GPL-3.0 | 657 | 2026-09-30 | صندوق أدوات إدارة Dataverse (ويندوز) |
| [MscrmTools.PCF-Controls](https://github.com/MscrmTools/MscrmTools.PCF-Controls) | GPL-3.0 | 102 | 2026-04-30 | كونترولات PCF جاهزة من المجتمع |
| [MsCrmTools.WebResourcesManager](https://github.com/MscrmTools/MsCrmTools.WebResourcesManager) | GPL-3.0 | 16 | 2026-09-11 | إدارة ملفات الويب جوه الحل |
| [MsCrmTools.Translator](https://github.com/MscrmTools/MsCrmTools.Translator) | GPL-3.0 | 9 | 2025-08-27 | ترجمة تسميات الجداول والحقول (عربي/إنجليزي) |
| [MscrmTools.SolutionLayersExplorer](https://github.com/MscrmTools/MscrmTools.SolutionLayersExplorer) | GPL-3.0 | 4 | 2026-11-13 | كشف مين عدّل إيه في الحل |
| [MscrmTools.FlowsConnectionReferenceReplacer](https://github.com/MscrmTools/MscrmTools.FlowsConnectionReferenceReplacer) | GPL-3.0 | 3 | 2025-07-04 | تبديل مراجع الاتصال بين البيئات |
| [MsCrmTools.MetadataDocumentGenerator](https://github.com/MscrmTools/MsCrmTools.MetadataDocumentGenerator) | GPL-3.0 | 10 | 2025-12-11 | توليد مستند توثيق للمخطط |
| [MscrmTools.FetchXmlTester](https://github.com/MscrmTools/MscrmTools.FetchXmlTester) | GPL-3.0 | 3 | 2025-03-28 | تجربة استعلامات FetchXML |
| [pbi-tools/pbi-tools](https://github.com/pbi-tools/pbi-tools) | AGPL-3.0 | 459 | 2026-01-30 | نسخ تقارير Power BI على شكل ملفات نصية (source control) |
| [TabularEditor/TabularEditor](https://github.com/TabularEditor/TabularEditor) | MIT | 1133 | 2026-09-11 | تحرير موديلات Power BI (النسخة 2 مجانية) |
| [DaxStudio/DaxStudio](https://github.com/DaxStudio/DaxStudio) | Ms-RL | 847 | 2026-12-14 | كتابة وقياس أداء استعلامات DAX |
| [microsoft/powerbi-desktop-samples](https://github.com/microsoft/powerbi-desktop-samples) | MIT | 2289 | 2026-12-01 | ملفات Power BI سامبل رسمية |
| [microsoft/PowerBI-visuals-tools](https://github.com/microsoft/PowerBI-visuals-tools) | MIT | 451 | 2026-12-04 | بناء visual مخصص لـ Power BI |
| [microsoft/fabric-samples](https://github.com/microsoft/fabric-samples) | MIT | 658 | 2026-12-07 | سامبلز Microsoft Fabric |
| [microsoft/PowerPlatformAdvocates](https://github.com/microsoft/PowerPlatformAdvocates) | MIT | 201 | 2026-02-24 | ورش ومحاضرات رسمية |
| [MicrosoftDocs/power-platform](https://github.com/MicrosoftDocs/power-platform) | CC-BY-4.0 | 530 | 2026-12-12 | مصدر توثيق مايكروسوفت (نص مفتوح) |

---

## اللي استبعدناه وليه (بصراحة)

| المشروع | ليه مش هنا |
|---|---|
| Power Apps Test Engine | مايكروسوفت بقت ترشّح بدالها **Power Platform Playwright samples**. صفحة توثيق Test Engine بتحوّل حاليًا على صفحة الـ deprecations. |
| `microsoft/Templates-for-Power-Platform` | مؤرشف (آخر تحديث 2026-01-13). |
| `microsoft/powerplatform-acceleration` | مؤرشف (2024-01-18). |
| `MscrmTools/PluginRegistration` | مفيش ملف رخصة في المستودع، فمينفعش نسميه مفتوح المصدر. |
| أدوات الـ HSE التجارية على AppSource | معظمها **مدفوع أو محتاج ترخيص**، ومينفعش نعرضها كمجاني. |
| مواصفة ISO 45001 | المواصفة نفسها **مدفوعة** (196 فرنك سويسري على موقع ISO). ممكن تبني نظامك على مبادئها، بس النص مش مجاني. |

---

## تنبيهات مهمة

- **بيانات السلامة فيها بيانات شخصية.** سجل الإصابة فيه اسم، وربما تشخيص طبي. متحطش بيانات حقيقية في المستودع ده ولا في بيئة تجريبية عامة. والتزم بقانون حماية البيانات في بلدك (في مصر: قانون حماية البيانات الشخصية 151 لسنة 2020).
- **الأرقام اللي بتتحسب لازم تكون معرّفة قبل ما تتحسب.** TRIR و LTIFR بيعتمدوا على "عدد ساعات العمل" و"عدد الحالات المسجلة". لو التعريف مختلف بين المواقع، الأرقام مش قابلة للمقارنة. عرّفها مكتوبة في المستودع ده وفي نظامك.
- **الإصدارات بتتغير.** كل حاجة هنا متحققة يوم 14 ديسمبر 2026. راجع الرابط بنفسك قبل ما تبني عليه قرار.
- **مفيش أي مفاتيح أو كلمات مرور في المستودع.** فيه `.gitignore` بيمنع تسجيلها، ومفيش أي بيانات اعتماد في أي ملف.

---

## أسئلة سريعة

**أنا مبتدئ خالص، أبدأ منين؟**
من [`docs/BEGINNER-GUIDE-AR.md`](docs/BEGINNER-GUIDE-AR.md)، وبعده `use-cases/01-incident-near-miss/`.

**ينفع أعمل كل ده ببلاش؟**
للتعلّم والتجربة: أيوه، بحساب Developer Plan المجاني. للإنتاج مع فريق: لأ، محتاج تراخيص. الحدود بالتفصيل في `docs/LICENSING-AR.md`.

**الأدوات المفتوحة المصدر دي بديل عن الترخيص؟**
لأ. `powerplatform-actions` و XrmToolBox بيخلوك تشتغل أسرع وأنضف، بس المنصة نفسها لسه محتاجة ترخيص.

**أقدر أستخدم القوالب في شغل شركة؟**
القوالب اللي كتبناها هنا (مخطط الجداول، معادلات Power Fx، مقاييس DAX، الشيك ليست) تحت رخصة [MIT](LICENSE): استخدمها وعدّلها ووزّعها، بشرط تحافظ على سطر حقوق النشر. أما الأدوات الخارجية فكل واحدة ليها رخصتها المكتوبة جنبها، وGPL-3.0 و AGPL-3.0 ليهم شروط لو هتوزّع تعديلات.

---

## المساهمة

المستودع ده مفتوح لأي حد عنده تصحيح، أو سيناريو جديد، أو ترجمة أحسن. مفيش حاجة محتاجة برمجة، والخطوات كلها بالتفصيل في [`CONTRIBUTING.md`](CONTRIBUTING.md). وأهم مساهمة دلوقتي: جرّب قالب على بيئة حقيقية وقول إيه اللي حصل.

الترخيص: [MIT](LICENSE).
