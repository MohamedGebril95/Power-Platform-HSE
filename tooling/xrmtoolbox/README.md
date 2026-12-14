# XrmToolBox: صندوق أدوات إدارة Dataverse

[العربية](README.md) | [English](README.en.md)

**إيه ده؟** برنامج ويندوز فيه عشرات الأدوات (إضافات) لإدارة Dataverse: تشوف المخطط، توثّق الجداول، تنقل مكونات بين البيئات، تعرف مين عدّل إيه. **مش منتج مايكروسوفت**، ده مشروع مجتمع مفتوح المصدر.

**ليه يهمك في HSE؟** لما الحل يكبر (15 جدول، 40 عمود، 5 تطبيقات)، الأسئلة بتبقى: إيه اللي اتغيّر؟ مين غيّره؟ إيه العلاقات المكسورة؟ الأدوات دي بتجاوب.

---

## الأداة الأساسية

### MscrmTools/XrmToolBox — GPL-3.0 — 657★ — آخر تحديث 2026-09-30
https://github.com/MscrmTools/XrmToolBox

- ويندوز فقط (.NET).
- بيتصل ببيئتك بحسابك، يعني الصلاحيات اللي عندك هي اللي هتشتغل بيها. **متستخدمش حساب أدمن للإنتاج لو مش محتاج.**
- الرخصة GPL-3.0: الاستخدام الداخلي حر. توزيع نسخة معدّلة له شروط.

**التثبيت:** نزّل من موقع المشروع الرسمي، وشغّل، وضيف الاتصال ببيئتك.

---

## إضافات مختارة (كلها متحققة من GitHub يوم 14 ديسمبر 2026)

| الإضافة | الرخصة | ★ | آخر تحديث | بتعمل إيه في شغل HSE |
|---|---|---|---|---|
| [MsCrmTools.MetadataDocumentGenerator](https://github.com/MscrmTools/MsCrmTools.MetadataDocumentGenerator) | GPL-3.0 | 10 | 2025-12-11 | تولّد مستند توثيق لكل الجداول والأعمدة. **ده أول حاجة تعملها** قبل أي مراجعة أو تسليم |
| [MsCrmTools.WebResourcesManager](https://github.com/MscrmTools/MsCrmTools.WebResourcesManager) | GPL-3.0 | 16 | 2026-09-11 | إدارة ملفات الويب (JS، صور، HTML) جوه الحل |
| [MsCrmTools.Translator](https://github.com/MscrmTools/MsCrmTools.Translator) | GPL-3.0 | 9 | 2025-08-27 | ترجمة تسميات الجداول والأعمدة (عربي/إنجليزي) وتصديرها في إكسيل. **مهم جدًا لواجهة عربية** |
| [MscrmTools.SolutionLayersExplorer](https://github.com/MscrmTools/MscrmTools.SolutionLayersExplorer) | GPL-3.0 | 4 | 2026-11-13 | تشوف مين عدّل إيه في الحل، وطبقات التعديل |
| [MscrmTools.FlowsConnectionReferenceReplacer](https://github.com/MscrmTools/MscrmTools.FlowsConnectionReferenceReplacer) | GPL-3.0 | 3 | 2025-07-04 | تبديل مراجع الاتصال بين البيئات بعد النقل (مشكلة متكررة في الـ ALM) |
| [MscrmTools.FetchXmlTester](https://github.com/MscrmTools/MscrmTools.FetchXmlTester) | GPL-3.0 | 3 | 2025-03-28 | تجربة استعلامات FetchXML قبل ما تحطها في تقرير أو كود |
| [MscrmTools.PCF-Controls](https://github.com/MscrmTools/MscrmTools.PCF-Controls) | GPL-3.0 | 102 | 2026-04-30 | كونترولات PCF جاهزة من المجتمع (مش إضافة XrmToolBox، لكنها في نفس العائلة) |

---

## بصراحة: حدود الأداة

- **مش مايكروسوفت.** الجودة بتختلف من إضافة لإضافة. جرّبها على بيئة تجريبية قبل الإنتاج.
- **فيه إضافات من غير ملف رخصة.** مثلًا `MscrmTools/PluginRegistration` مفيش فيه LICENSE، فمينفعش نعتبره مفتوح المصدر. متحطش أدوات مجهولة الرخصة في مسار عمل رسمي.
- **ويندوز فقط.** مفيش نسخة ماك أو لينكس.
- **بتشتغل على بيانات حقيقية.** أي إضافة بتعدّل بيانات (زي نقل سجلات) لازم تتجرب على نسخة أول.
