# الأتمتة: أربعة مسارات

الحل ده فيه 4 مسارات في Power Automate، وكل واحد بيحل مشكلة واحدة واضحة:

| المسار | بيبدأ إمتى | بيعمل إيه |
|---|---|---|
| 1. إشعار البلاغ الجديد | لما بلاغ جديد يتسجل | يبعت للمشرف ومدير الموقع، ويأكد للمبلّغ برقم البلاغ |
| 2. إسناد الإجراء التصحيحي | لما إجراء جديد يتسجل | يبعت للمالك بميعاده، ولو الأولوية عالية ينبّه السلامة كمان |
| 3. تصعيد المتأخر يومياً | كل يوم الصبح | يلاقي الإجراءات اللي فات ميعادها ويصعّدها على مستويات |
| 4. تأكيد الإغلاق | لما إجراء يتحول لـ Completed | يبعت موافقة، ولو اتأكد يقفل الإجراء ويحدّث البلاغ |

> **حالة المسارات:** مكتوبة خطوة بخطوة من توثيق مايكروسوفت، **وما اتبنتش ولا اتشغلت على بيئة حقيقية**. أسماء الإجراءات وبارامترات المشغّل مأخوذة من صفحات الكونكتورات الرسمية، لكن التعبيرات نفسها ما اتجربتش. أول تشغيل هيوريك الاسم الحقيقي لكل حقل في التينانت بتاعك، وده طبيعي.

## قبل ما تبدأ: تصنيف الكونكتورات

التصنيف ده من صفحات مايكروسوفت نفسها، وبيفرق في الفلوس:

| الكونكتور | التصنيف | يعني إيه |
|---|---|---|
| Microsoft Dataverse | **Premium** | محتاج ترخيص Power Apps أو Power Automate Premium (التجربة المجانية بتغطيه) |
| Approvals | Standard | شغال على أي ترخيص |
| Office 365 Outlook | Standard | شغال على أي ترخيص |
| Microsoft Teams | Standard | شغال على أي ترخيص |
| Planner | Standard | شغال على أي ترخيص، بس محتاج خطة ومجموعة موجودة |

يعني: **كل المسارات دي بتستخدم Dataverse**، وبالتالي محتاجة ترخيص مدفوع أو تجربة. مش هتشتغل على حساب Microsoft 365 عادي من غير Power Apps. الروابط في [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md).

## قاعدة واحدة بتفصل الحل عن الفوضى

Dataverse بيخزن قيمة قائمة الاختيار كرقم، والرقم بيتحدد بترتيب القيم وقت الإنشاء. لو قارنت برقم في أي شرط، أي تعديل في ترتيب القيم بيكسر المسار بصمت.

عشان كده كل الشروط هنا بتقارن **النص**. والتعبير المحصّن اللي بيشتغل في الحالتين:

```
coalesce(triggerOutputs()?['body/hse_severity@OData.Community.Display.V1.FormattedValue'], string(triggerOutputs()?['body/hse_severity']))
```

ده بياخد النص المنسّق لو موجود، ويرجع للقيمة الخام لو مش موجود. أول تشغيل هيوريك في سجل التشغيل أي واحد فيهم اللي التينانت بيرجعه، وبعدها تقدر تبسّط التعبير لو حبيت.

---

## المسار 1: إشعار البلاغ الجديد

**بيحل مشكلة:** البلاغ اللي بيقعد في الجدول من غير ما حد يشوفه أسوأ من مفيش نظام، لأنه بيدّي إحساس كاذب إن فيه متابعة.

### المشغّل

إجراء Dataverse: **When a row is added, modified or deleted**.

| البارامتر | القيمة |
|---|---|
| Change type | Added |
| Table name | hse_incidents |
| Scope | Organization |
| Filter rows | (سيبه فاضي) |

### الخطوات

1. **Compose** اسمه `ملخص البلاغ`، القيمة:
   `concat(triggerOutputs()?['body/hse_number'], ' — ', triggerOutputs()?['body/hse_title'])`
2. **Get a row by ID** على جدول `hse_sites`، والـ Row ID:
   `triggerOutputs()?['body/_hse_site_value']`
   الاسم `_hse_site_value` هو اللي الكونكتور بيستخدمه لحقل الـ Lookup. لو مش لاقيه، اختار الحقل من قايمة المحتوى الديناميكي بدل ما تكتبه.
3. **Compose** اسمه `درجة الخطورة`، القيمة هي تعبير `coalesce` اللي فوق.
4. **Condition**: `@or(equals(outputs('درجة_الخطورة'), 'Lost time'), equals(outputs('درجة_الخطورة'), 'Permanent or fatal'))`
   - **لو صح (حادث بليغ):**
     a. **Post message in a chat or channel** (Teams): Post as = Flow bot، Post in = Channel، واختار الفريق والقناة بتوع السلامة. الرسالة: `ملخص البلاغ` + الموقع + الخطورة.
     b. **Send an email (V2)** (Outlook): إلى `hse_manageremail` بتاع الموقع + إيميل مسؤول السلامة. الموضوع: `حادث بليغ: ` + الملخص.
   - **لو غلط:**
     a. **Post message in a chat or channel** للقناة بس، من غير إيميل. الفكرة إن الإيميل محجوز للحاجات اللي محتاجة رد فعل فوري.
5. **Send an email (V2)** للمبلّغ على `triggerOutputs()?['body/hse_reporteremail']`: «وصل بلاغك رقم … ومشرف الموقع اتبلغ.»
6. (اختياري) **Update a row** على `hse_incidents` لو عايز تحوّل الحالة لـ `Triage` تلقائياً. **الحزمة دي مش بتعمل كده بالقصد:** الحالة بتتغير لما إنسان يفتح البلاغ، عشان «Triage» تبقى معناها إن حد شاف، مش إن مسار اشتغل.

### الترخيص هنا
Dataverse = Premium. Teams و Outlook = Standard. يعني المسار كله محتاج ترخيص Power Apps/Power Automate مدفوع أو تجربة.

### إزاي تختبره
سجّل بلاغ من التطبيق بخطورة `Near miss` → لازم تشوف رسالة Teams وإيميل تأكيد، ومن غير إيميل تصعيد. بعدين سجّل بلاغ بخطورة `Lost time` → لازم تشوف الإيميل.

### إيه اللي ممكن يفشل
- `_hse_site_value` غلط أو فاضي → خطوة Get a row بتفشل. السبب الغالب إن البلاغ اتسجل من غير موقع.
- الرسالة مش بتوصل لأن البوت مش مضاف للفريق. ده إعداد في Teams مش في المسار.

---

## المسار 2: إسناد الإجراء التصحيحي

**بيحل مشكلة:** الإجراء اللي بيتكتب في اجتماع ومحدش بيعرف إنه بقى على عاتقه.

### المشغّل
**When a row is added, modified or deleted** — Change type = Added، Table = `hse_correctiveactions`، Scope = Organization.

### الخطوات
1. **Get a row by ID** على `hse_incidents` بالمعرّف `triggerOutputs()?['body/_hse_incident_value']`
2. **Get a row by ID** على `hse_sites` بالمعرّف `outputs('Get_a_row_by_ID')?['body/_hse_site_value']`
3. **Send an email (V2)** للمالك `triggerOutputs()?['body/hse_owneremail']`:
   - الموضوع: `إجراء تصحيحي جديد: ` + `triggerOutputs()?['body/hse_title']`
   - النص: البلاغ، الموقع، الميعاد `formatDateTime(triggerOutputs()?['body/hse_duedate'], 'dd/MM/yyyy')`، والأولوية.
4. **Condition** على الأولوية: لو `High` أو `Critical` → **Send an email (V2)** لمدير الموقع + مسؤول السلامة.
5. (اختياري) **Create a task** (Planner): محتاج Group Id و Plan Id، والـ Assigned User Ids بياخد **معرّف المستخدم** مش الإيميل، فمحتاج خطوة زيادة تجيبه. ده أكتر جزء هيعطّلك، ومسجّل في قائمة النواقص.

### إزاي تختبره
من شاشة المراجعة، سجّل إجراء لمالك مختلف عنك → الإيميل لازم يوصله هو.

---

## المسار 3: تصعيد الإجراءات المتأخرة (يومي)

**بيحل مشكلة:** الإجراء اللي فات ميعاده وبيقعد شهر من غير ما حد ياخد باله. ده أهم مسار في الحزمة، لأنه اللي بيحوّل النظام من أرشيف لمتابعة.

### المشغّل
**Recurrence** — كل يوم، الساعة 7 الصبح، في المنطقة الزمنية بتاعتك (Africa/Cairo).

### الخطوات
1. **List rows** على `hse_correctiveactions`:
   - Filter rows: `hse_duedate lt '@{formatDateTime(utcNow(),'yyyy-MM-dd')}'`
   - Top count: 5000
2. **Apply to each** على `value`:
   1. **Compose** `حالة الإجراء` بتعبير `coalesce` (نفس فكرة المسار 1، بس على `hse_status`).
   2. **Condition**: الحالة **مش** في (Completed, Verified closed, Cancelled) **و** (`hse_lastremindedon` فاضي **أو** أقدم من 3 أيام).
      الشرط التاني هو اللي بيمنع 5 إيميلات في نفس اليوم لو المسار اشتغل كذا مرة.
   3. **Send an email (V2)** للمالك: «الإجراء … فات ميعاده بـ `div(sub(ticks(utcNow()), ticks(item()?['hse_duedate'])), 864000000000)` يوم.»
   4. **Condition** لو التأخير أكبر من 14 يوم → **Send an email (V2)** لمدير الموقع.
   5. **Condition** لو التأخير أكبر من 30 يوم → إيميل لمسؤول السلامة، بموضوع فيه كلمة **Escalation**.
   6. **Update a row** على `hse_correctiveactions`: `hse_lastremindedon` = `utcNow()`.

### حساب الميزانية
المسار ده بيشتغل مرة كل يوم. 30 تشغيل في الشهر لوحده، + تشغيل لكل إجراء متأخر. لو عندك 40 إجراء متأخر، ده 1200 تشغيل في الشهر، **وهو أكبر من 750** بتوع بيئة المطوّر. الحل: شغّله أسبوعياً في التجربة، أو قلّل التصعيد لإيميل واحد مجمّع بدل إيميل لكل إجراء.

---

## المسار 4: تأكيد الإغلاق بموافقة

**بيحل مشكلة:** «خلصت» كلمة المالك، مش دليل. الإجراء بيتقفل لما حد تاني يشوف الدليل.

### المشغّل
**When a row is added, modified or deleted** — Change type = Modified، Table = `hse_correctiveactions`، Scope = Organization، **Select columns** = `hse_status`.

اختيار العمود في Select columns بيقلل التشغيل: المسار بيقوم بس لما الحالة تتغير (أو تبقى في الحمولة)، مش مع كل تعديل على الملاحظات.

### الخطوات
1. **Compose** `حالة الإجراء` (تعبير `coalesce`).
2. **Condition**: الحالة = `Completed`، وإلا **Terminate**.
3. **Get a row by ID** على `hse_incidents` بالمعرّف `triggerOutputs()?['body/_hse_incident_value']`
4. **List rows** على `hse_team`، وبعدها **Filter array** (Data Operation، Standard) بشرط إن الدور = `HSE officer`، وبعدها **Compose** `approver` = `first(outputs('Filter_array'))?['hse_email']`.
5. **Condition** لو `approver` فاضي → استخدم `hse_manageremail` بتاع الموقع كبديل، واكتب في تفاصيل الموافقة إن ده بديل. (مسار بيقف عشان مفيش مسؤول سلامة متسجل = مسار مش هيتشغل أصلاً.)
6. **Start and wait for an approval**:
   - Approval type: **Approve/Reject – First to respond**
   - Assigned to: `approver`
   - Title: `تأكيد إغلاق إجراء: ` + `triggerOutputs()?['body/hse_title']`
   - Details: رقم البلاغ، الموقع، ملاحظات التنفيذ، والدليل (رابط العنصر في Dataverse).
7. **Condition** على `outputs('Start_and_wait_for_an_approval')?['body/outcome']` = `Approve`:
   - **لو موافق:**
     a. **Update a row** على `hse_correctiveactions`: `hse_status` = `Verified closed`، `hse_verifiedbyemail` = `approver`، `hse_verifiedon` = `utcNow()`، `hse_verificationnotes` = `outputs('Start_and_wait_for_an_approval')?['body/comments']`
     b. **List rows** على `hse_correctiveactions` بفلتر `_hse_incident_value eq '<id>'`
     c. **Filter array** على الحالات المفتوحة (مش Verified closed ومش Cancelled)
     d. **Condition** لو العدد = 0 → **Update a row** على البلاغ: `hse_status` = `Awaiting verification`، وإيميل لمسؤول السلامة: «كل الإجراءات اتأكدت، البلاغ جاهز للإقفال.»
   - **لو مرفوض:**
     a. **Update a row**: `hse_status` = `Reopened`، والملاحظات = سبب الرفض.
     b. **Send an email (V2)** للمالك بسبب الرفض. من غير السبب، الرفض بيبقى إهانة مش تصحيح.

### ملاحظة على الموافقات
توثيق مايكروسوفت بيقول إن إيميلات الموافقة بتيجي من حساب قياسي، وإن المستخدمين الضيوف (Guests) مش بيقدروا يوافقوا من الإيميل ولازم يدخلوا Power Automate. لو فريقك فيه ضيوف، اعرف ده من الأول.

---

## اللي المسارات دي مش بتعمله

- **مفيش معالجة أخطاء متقدمة.** مفيش Scopes ولا Try/Catch ولا Terminate بأكواد. اللي موجود هو السلوك الافتراضي: المسار بيفشل وبيظهر في سجل التشغيل. ده مقبول في التجربة، ومش مقبول في الإنتاج، والفرق مكتوب في الدليل.
- **مفيش إعادة محاولة ذكية.** الإجراءات بتستخدم إعدادات إعادة المحاولة الافتراضية.
- **مفيش إشعار SMS.** الكونكتورات المجانية مفيهاش SMS، واللي فيها مدفوع.
- **مفيش تكامل مع البريد الداخلي (Exchange on-premises).** لو شركتك كده، محتاج Gateway، وده موضوع تاني.
