# التطبيقات و Dataverse: اللغة، المخطط، الكونكتورز، والـ SDKs

[العربية](README.md) | [English](README.en.md)

ده المجلد اللي بتقضي فيه أغلب وقتك في حل HSE: تصميم الجداول، وكتابة معادلات Power Fx، وتوصيل الحل بأنظمة تانية.

---

## 1. محرك Power Fx — MIT — 3362★ — آخر تحديث 2026-12-11

https://github.com/microsoft/Power-Fx

**إيه ده؟** لغة المعادلات اللي بتكتب بيها منطق التطبيق (زي `If` و `Filter` و `Patch`). المستودع ده فيه **محرك اللغة نفسه مفتوح المصدر**، وفيه محرر تجريبي في المتصفح تتعلم بيه من غير ما تفتح Power Apps.

**مهم:** المحرك مفتوح المصدر، لكن **المنصة اللي بتشغّل التطبيق مقفولة**. يعني تقدر تقرا المحرك وتساهم فيه، لكن تشغيل تطبيق فعلي لسه محتاج ترخيص.

**في HSE:** كل معادلة في `../../templates/power-fx/` مكتوبة بـ Power Fx. لو مش فاهم معادلة، جرّبها في المحرر التجريبي.

---

## 2. أدوات المخطط والملفات

### microsoft/PowerApps-Tooling — MIT — 451★ — آخر تحديث 2026-11-30
أدوات لفك وتركيب ملفات `.msapp` (ملف تطبيق canvas). بتفيدك لو عايز تحط تطبيقك على Git بصيغة نصية تقدر تقارنها.
https://github.com/microsoft/PowerApps-Tooling

### microsoft/PowerApps-Samples — MIT — 2014★ — آخر تحديث 2026-10-29
سامبلز مايكروسوفت الرسمية، وفيها أمثلة Dataverse وكونترولات PCF وتطبيقات كاملة.
https://github.com/microsoft/PowerApps-Samples

### pnp/powerplatform-samples — MIT — 462★ — آخر تحديث 2026-11-14
معرض سامبلز المجتمع (PnP). فيه مكونات جاهزة كتير، بس راجع كل سامبل قبل ما تحطه في حل إنتاجي.
https://github.com/pnp/powerplatform-samples

### microsoft/powercat-creator-kit — MIT — 408★ — آخر تحديث 2025-03-10
مكونات تصميم جاهزة لتطبيقات canvas (أزرار، هيدرز، تنبيهات) بتخلي التطبيق شكله محترم من غير مصمم. **آخر تحديث 2025**، فاختبر التوافق مع إصدارك الحالي.
https://github.com/microsoft/powercat-creator-kit

### microsoft/Power-CAT-Tools — MIT — 111★ — آخر تحديث 2025-11-06
أدوات من فريق Power CAT في مايكروسوفت: فحص التطبيقات وتوثيقها وتحسينها.
https://github.com/microsoft/Power-CAT-Tools

---

## 3. الكونكتورز

### microsoft/PowerPlatformConnectors — MIT — 1310★ — آخر تحديث 2026-12-11
تعريفات الكونكتورز الرسمية (OpenAPI). منها تتعلم إزاي تبني **كونكتور مخصص** لنظام عندك (مثلًا نظام إدارة الصيانة أو نظام الحضور)، بدل ما تدخل البيانات بإيدك.
https://github.com/microsoft/PowerPlatformConnectors

**الترخيص:** الكود MIT، لكن استخدام الكونكتور في تشغيل حل ممكن يحتاج ترخيص Premium. التصنيف (Standard/Premium) مكتوب في التوثيق: `https://learn.microsoft.com/en-us/connectors/connector-reference/`

---

## 4. SDKs للبيانات (مهمة لو عندك بيانات قديمة)

### microsoft/PowerPlatform-DataverseClient-Python — MIT — 64★ — آخر تحديث 2026-12-12
SDK بايثون رسمي لـ Dataverse. لو عندك آلاف سجلات الحوادث في إكسيل أو قاعدة قديمة، ده الطريق الأنضف لنقلها وتحليلها.
https://github.com/microsoft/PowerPlatform-DataverseClient-Python

### microsoft/PowerPlatform-DataverseServiceClient — MIT — 316★ — آخر تحديث 2025-06-12
SDK .NET لـ Dataverse، لو فريقك بيشتغل C#.
https://github.com/microsoft/PowerPlatform-DataverseServiceClient

### microsoft/PowerPlatform-DataverseModelBuilder — MIT — 24★ — آخر تحديث 2025-12-31
بيولّد كلاسات من مخطط Dataverse، يعني بدل ما تكتب `hse_incident` بإيدك في الكود، بيتولد لك كود آمن من الأخطاء.
https://github.com/microsoft/PowerPlatform-DataverseModelBuilder

---

## 5. الاختبار الآلي

### microsoft/power-platform-playwright-samples — MIT — 47★ — آخر تحديث 2026-10-28
سامبلز مايكروسوفت لاختبار تطبيقات Power Platform بـ Playwright (TypeScript). ده المسار اللي مايكروسوفت بترشّحه بدل **Power Apps Test Engine** القديم.
https://github.com/microsoft/power-platform-playwright-samples

**في HSE:** اختبار آلي مفيد جدًا في حالة واحدة: لما يكون عندك منطق حرج (زي حساب درجة الخطورة أو تحويل بلاغ لتصريح). اختبر المنطق ده تلقائيًا بدل ما تجربه بإيدك كل مرة.
