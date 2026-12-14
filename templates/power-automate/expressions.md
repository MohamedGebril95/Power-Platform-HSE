# تعبيرات وفلترات Power Automate لـ flows السلامة

[العربية](expressions.md) | [English](expressions.en.md)

التعبيرات والفلاتر اللي بتتكرر في كل flow سلامة تقريبًا. انسخ التعبير في تاب **Expression** في قائمة المحتوى الديناميكي، ومتكتبهوش بإيدك جوه الخانة.

---

## 1. التواريخ والوقت

| الهدف | التعبير |
|---|---|
| تاريخ النهاردة بصيغة `yyyy-MM-dd` | `formatDateTime(utcNow(), 'yyyy-MM-dd')` |
| الوقت الحالي بتوقيت مصر | `convertFromUtc(utcNow(), 'Egypt Standard Time', 'dd/MM/yyyy HH:mm')` |
| بعد سبع أيام | `addDays(utcNow(), 7)` |
| بعد ستين يوم | `addToTime(utcNow(), 60, 'Day')` |
| عدد الأيام بين وقوع الحادث وتاريخ البلاغ | `div(sub(ticks(triggerOutputs()?['body/hse_reportedon']), ticks(triggerOutputs()?['body/hse_occurredon'])), 864000000000)` |
| أول يوم في الشهر الحالي | `formatDateTime(startOfMonth(utcNow()), 'yyyy-MM-dd')` |

`'Egypt Standard Time'` ده اسم منطقة زمنية بنظام ويندوز. أي بلد تانية بتستخدم اسمها في ويندوز (`'GMT Standard Time'` لبريطانيا مثلًا). ودالة `convertFromUtc` بتاخد الشكل ده.

---

## 2. شروط هتكتبها كتير

| القاعدة | التعبير |
|---|---|
| الحادث بليغ | `or(equals(triggerOutputs()?['body/hse_type'], 'fatality'), equals(triggerOutputs()?['body/hse_type'], 'lost_time'))` |
| علامة "مسجل" متعلمة | `equals(triggerOutputs()?['body/hse_recordable'], true)` |
| البلاغ اتأخر | `greater(int(div(sub(ticks(triggerOutputs()?['body/hse_reportedon']), ticks(triggerOutputs()?['body/hse_occurredon'])), 864000000000)), 1)` |
| الإجراء مالوش مسؤول | `empty(triggerOutputs()?['body/_hse_owner_value'])` |
| حقل نصي فاضي | `empty(triggerOutputs()?['body/hse_description'])` |

**خد بالك من أعمدة الاختيار (choice).** عمود الاختيار في Dataverse بيوصل رقم صحيح، والرقم ده بيعتمد على ترتيب الاختيارات في بيئتك. مقارنته بنص ممكن ما تتطابقش أبدًا من غير ما تاخد بالك. فيه طريقتين آمنتين:

- قارن بـ **القيمة المنسّقة** اللي الـ trigger بيرجعها مع الصف: `equals(triggerOutputs()?['body/hse_type@OData.Community.Display.V1.FormattedValue'], 'Fatality')`. لازم النص يطابق لغة بيئتك بالظبط.
- الأفضل: ضيف **عمود نعم/لا** للقرار (مثلًا `hse_serious`). قاعدة عمل (business rule) بتظبطه، والـ flow بيقراه، والـ flow بيبقى مش معتمد على أرقام الاختيارات.

---

## 3. مشغّل Dataverse: فلترة الصفوف

اختار المشغّل **When a row is added, modified or deleted**، ونوع التغيير `Added`. استخدم **Select columns** تصغّر حجم البيانات اللي بتتبعت، و **Filter rows** تحط فيها الشرط. الفلتر بيتكتب بصيغة OData:

```
hse_recordable eq true
```
```
hse_closedon eq null and hse_duedate lt 2026-12-14
```
```
_hse_site_value eq 00000000-0000-0000-0000-000000000000
```

بدّل الـ GUID بـ id موقع حقيقي؛ النمط `_..._value` هو اللي بتفلتر بيه عمود lookup. ولو مشيت من غير فلتر، الـ flow هيشتغل على كل تغيير في الجدول، وده اللي بيخلي الـ flows بطيئة ومكلفة.

---

## 4. شروط التشغيل (عشان الـ flow ما يبدأش أصلًا)

من **Settings ← Trigger conditions** بتاعة المشغّل:

```
@equals(triggerOutputs()?['body/hse_recordable'], true)
```

ده بيوقف التشغيل قبل ما يستهلك أي حاجة. استخدمه بدل شرط `If` جوه الـ flow لما الشرط ثابت.

---

## 5. نمط الموافقة (تصريح عمل)

1. المشغّل: صف جديد على `hse_permit`، مع فلتر على حالة المسودة.
2. الأكشن **Start and wait for an approval**، والنوع *Approve/Reject - First to respond*، ومسند لمسؤول السلامة.
3. الشرط: `equals(outputs('Start_and_wait_for_an_approval')?['body/outcome'], 'Approve')`
4. عند الموافقة: **Update a row**، والتصريح يتحول لـ موافق، ويتكتب `hse_approvedby` و `hse_approvedon`.
5. عند الرفض: التحديث لـ مرفوض، والتعليق يرجع لصاحب الطلب.

كونكتور Approvals **Standard**، يعني مش بيضيف شرط ترخيص مميز. تأكد من ده على صفحة الكونكتور قبل ما توعد حد بيه.

---

## 6. التذكير والتصعيد (الإجراءات التصحيحية)

flow مجدول، مرة كل يوم:

1. **List rows** من `hse_actions`، والفلتر: `hse_closedon eq null and hse_duedate le addDays(utcNow(), 7)`
2. **Apply to each**: ذكّر المسؤول بالإجراء وتاريخ استحقاقه.
3. **List rows** تانية، والفلتر: `hse_closedon eq null and hse_duedate lt utcNow()`، وابعت التصعيد للمدير.

قائمتين، رسالتين. ينفع قائمة واحدة فيها `If` جواها، بس قائمتين أسهل في القراءة وأسهل في إنك توقف واحدة منهم لوحدها.

---

## 7. نص إيميل بيفتح صح في Outlook

خلّي الـ HTML بسيط وحط الحقول في جدول. Outlook بيتجاهل جزء كبير من CSS الحديث.

```html
<p>A new incident was reported.</p>
<table cellpadding="6" cellspacing="0" border="1">
  <tr><td><b>Reference</b></td><td>@{triggerOutputs()?['body/hse_number']}</td></tr>
  <tr><td><b>Type</b></td><td>@{triggerOutputs()?['body/hse_type@OData.Community.Display.V1.FormattedValue']}</td></tr>
  <tr><td><b>Site</b></td><td>@{triggerOutputs()?['body/_hse_site_value@OData.Community.Display.V1.FormattedValue']}</td></tr>
  <tr><td><b>Description</b></td><td>@{triggerOutputs()?['body/hse_description']}</td></tr>
</table>
```

ابني لينك السجل من متغير بيئة (environment variable)، مش من رابط مكتوب بالثابت.

---

## 8. قاعدتين بيوفروا flows كتير

1. **متلفّش على كل حاجة.** فلتر عند المشغّل أو جوه `List rows`؛ الـ flow اللي بيقرا الجدول كله كل يوم بيوصل لحدود الاستخدام وبيتكلّف.
2. **متحطش سر (secret) جوه أكشن في الـ flow.** استخدم connection، أو متغير بيئة في الحل، أو Key Vault.
