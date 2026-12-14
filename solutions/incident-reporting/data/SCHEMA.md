# مخطط البيانات

الحل ده مبني على **6 جداول** في Dataverse، كلها بنفس البادئة `hse_`. الجداول مش كتير بالقصد: كل جدول موجود عشان حاجة معينة في الشغل اليومي، ومفيش جدول موجود عشان الشكل يبقى كامل.

> **حالة المخطط:** مكتوب ومراجَع سطر بسطر، **بس عمره ما اتبني ولا اتشغّل على بيئة Power Platform حقيقية**. الأنواع والأسماء هنا مأخوذة من توثيق مايكروسوفت الرسمي (الروابط في [`../../reference/VERIFICATION.md`](../../reference/VERIFICATION.md))، لكن خطوة "اعمل الجدول ده" في الدليل محدش جربها على تينانت حقيقي. لو بنيته وطلع فيه غلط، افتح Issue.

## العلاقات

```mermaid
erDiagram
    hse_site ||--o{ hse_incident : "الموقع"
    hse_site ||--o{ hse_team : "موقع الفريق"
    hse_site ||--o{ hse_exposurehours : "ساعات التعرض"
    hse_incident ||--o{ hse_personinvolved : "الأشخاص المتأثرون"
    hse_incident ||--o{ hse_correctiveaction : "الإجراءات"
```

`hse_team` مستقل عن البلاغات: هو جدول أدوار، مش جزء من دورة حياة البلاغ.

## قرارات تصميمية اتاخدت بالقصد

دي أهم حاجة في الملف، لأنها اللي بتفسّر شكل المخطط. كل قرار ليه سبب، وليه كلفة.

**1. اسم العمود الظاهر = اسمه في قاعدة البيانات.** يعني العمود اللي هتعمله اسمه `hse_reportedon` هيظهر بنفس الاسم ده في Power Apps وفي Power Automate وفي Power BI. الشكل مش حلو في القوايم، بس كل معادلة في الدليل هتلزق زي ما هي. لو خليت الاسم الظاهر "Reported on" هتضطر تكتب `'Reported on'` بعلامات تنصيص في Power Fx، ودي أول حاجة بتكسر نسخ ولصق عند المبتدئين. الكلفة: الصفوف في العروض أقل جمالاً. الحل: اكتب الشرح العربي في حقل **Description** بتاع كل عمود، وهو اللي بيظهر كتلميح في التطبيق.

**2. الإيميل مخزّن كنص، مش Lookup لنظام المستخدمين.** `hse_reporteremail` و`hse_owneremail` أعمدة نص. السبب: الفلترة على Lookup في تطبيق canvas بتعمل تحذير delegation، وتخلي الأتمتة تحتاج خطوة إضافية عشان توصل للإيميل. النص بيتفلتر منه عادي، وبيشتغل في Power BI من غير علاقة زيادة. الكلفة: مش هتلاقي "Assigned to me" الجاهزة في التطبيقات model-driven، ومش هتعرف تغيّر اسم الشخص في كل مكان لما يتغيّر إيميله. الحل لما تكبر: حوّلها لـ Lookup وزوّد عمود مالك، وده مذكور كخطوة تطوير في آخر الدليل.

**3. الصور في عمود File مش Image.** Dataverse بيسمح بعمود Image واحد لكل جدول، والـ File بياخد أكتر من ملف. التحقيق في حادث محتاج 3-4 صور من زوايا مختلفة. الكلفة: عرض الصور جوه التطبيق محتاج خطوة زيادة، والرفع نفسه محتاج الفورم (سبب تقني مشروح في [`../app/APP.md`](../app/APP.md)).

**4. جدول ساعات التعرض موجود.** من غيره LTIFR مجرد رقم بلا معنى. أي حد بيعرض معدل إصابات من غير ساعات عمل بيضحك على نفسه.

**5. جدول الأشخاص منفصل.** البلاغ اللي فيه مصابين اتنين مش بلاغ واحد بشخص واحد. الفصل ده كمان بيخلي البيانات الشخصية (الاسم الكامل) في جدول تقدر تحط عليه صلاحيات أضيق من باقي البلاغ.

**6. قوايم الاختيار عامة (Global Choices) وبالقيم الإنجليزية.** عامة عشان تعدّل القايمة مرة واحدة. إنجليزية عشان القيم دي بتتحول لنصوص في مقاييس DAX وفي شروط Power Automate، ولو العربية اتغيّرت يوم، كل المعادلات بتتكسر. النصوص اللي الناس بتقراها في التطبيق عربية، والقيم اللي بتتخزن إنجليزية. لو محتاج عرض عربي للقيم، اعمله في طبقة العرض مش في البيانات.

## الجداول

### hse_site — الموقع

كل بلاغ لازم يتبع موقع. الجدول ده هو اللي بيغذّي القوايم المنسدلة، ولو أضفت موقع جديد مش محتاج تلمس التطبيق.

| العمود | النوع | مطلوب | ليه موجود |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | الاسم اللي هيظهر في القايمة المنسدلة. هو العمود الأساسي للجدول. |
| `hse_code` | Text 20 | Yes | كود قصير (مثال ALX-01). بيتكتب في التقارير الورقية، فوجوده بيقرّب النظام من الواقع. |
| `hse_city` | Text 100 | No | المدينة. مفيد في لوحة المؤشرات لو عندك مواقع في أكتر من محافظة. |
| `hse_manageremail` | Text (Email) 200 | No | إيميل مدير الموقع. الأتمتة بتستخدمه في التصعيد، فمش محتاج تدوّر على حد وقت الحادث. |
| `hse_isactive` | Yes/No | Yes | اقفل الموقع بدل ما تمسحه. المسح بيكسر البلاغات القديمة المرتبطة بيه. |

### hse_team — أعضاء الفريق

جدول صغير بيقول مين بيعمل إيه في أي موقع. منه التطبيق بيعرف يعرض شاشة المراجعة لمين، والأتمتة بتعرف تبعت لمين.

| العمود | النوع | مطلوب | ليه موجود |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | اسم الشخص. العمود الأساسي. |
| `hse_email` | Text (Email) 200 | Yes | نفس الإيميل اللي بيدخل بيه على Power Apps. التطبيق بيقارنه بـ User().Email. |
| `hse_role` | Choice hse_role | Yes | Reporter / Supervisor / HSE officer / Manager. ده اللي بيحدد الشاشات. |
| `hse_site` | Lookup -> hse_site | No | الموقع الأساسي للشخص. سيبه فاضي لو بيغطي أكتر من موقع. |
| `hse_isactive` | Yes/No | Yes | لو حد مشي، اقفله. الإيميل لسه موجود في البلاغات القديمة. |

### hse_incident — بلاغ حادث أو near miss

قلب الحل. صف واحد لكل بلاغ، من لحظة ما العامل يبعته لحد ما يتقفل.

| العمود | النوع | مطلوب | ليه موجود |
|---|---|---|---|
| `hse_title` | Text 200 | Yes | جملة واحدة تصف اللي حصل. العمود الأساسي، وهو اللي بيظهر في كل القوايم. |
| `hse_number` | Autonumber | Yes | الرقم اللي الناس هتتكلم بيه. صيغة مقترحة: INC-{DATETIMEUTC:yyyy}-{SEQNUM:4}. |
| `hse_type` | Choice hse_incidenttype | Yes | حادث ولا near miss ولا فعل ولا حالة غير آمنة. الفرق ده هو أساس كل المؤشرات. |
| `hse_severity` | Choice hse_severity | Yes | أشد حاجة حصلت فعلاً، مش أسوأ حاجة كان ممكن تحصل. |
| `hse_category` | Choice hse_hazardcategory | Yes | نوع الخطر. ده اللي بيخليك تشوف النمط المتكرر بعد 6 شهور. |
| `hse_occurredon` | Date and Time | Yes | وقت الحادث نفسه، مش وقت الإبلاغ. |
| `hse_site` | Lookup -> hse_site | Yes | الموقع. |
| `hse_area` | Text 100 | No | المنطقة أو الخط جوه الموقع (مثال: خط التعبئة 2). |
| `hse_description` | Multiline 4000 | Yes | إيه اللي حصل بالتفصيل. ده أهم حقل في البلاغ. |
| `hse_immediateaction` | Multiline 2000 | No | اللي اتعمل فوراً: إسعاف أولي، فصل الكهربا، تعطيل المعدة. |
| `hse_personsaffected` | Whole number | No | عدد الناس المتأثرين. صفر مسموح ومفهوم في الـ near miss. |
| `hse_losttime` | Yes/No | No | هل فيه يوم عمل ضاع؟ ده اللي بيدخل في حساب LTIFR. |
| `hse_dayslost` | Whole number | No | عدد الأيام المفقودة. |
| `hse_isrecordable` | Yes/No | No | هل الحالة تُحسب ضمن الحالات المسجلة حسب معيار شركتك؟ القرار ده لصاحب الحل، مش للنظام. |
| `hse_reporteremail` | Text (Email) 200 | Yes | إيميل اللي بلّغ، بيتكتب تلقائياً من جلسة الدخول. مخزّن كنص مش كـ lookup، والسبب مشروح في SCHEMA. |
| `hse_reportername` | Text 100 | No | اسم المبلّغ زي ما ظاهر في حسابه. |
| `hse_reporterphone` | Text (Phone) 30 | No | رقم للتواصل لو محتاج توضيح. مش إجباري. |
| `hse_reportedon` | Date and Time | Yes | وقت الإرسال. بيتحسب في التطبيق لحظة الحفظ. |
| `hse_status` | Choice hse_incidentstatus | Yes | حالة البلاغ. الحركة بين القيم دي هي اللي بتوضح شغل المشرف. |
| `hse_triagedbyemail` | Text (Email) 200 | No | مين عمل المراجعة الأولية وامتى. |
| `hse_triagedon` | Date and Time | No | وقت المراجعة الأولية. |
| `hse_investigationduedate` | Date Only | No | آخر ميعاد للتحقيق. التطبيق بيحطه + يومين افتراضياً، وده قرار تشغيلي تقدر تغيّره. |
| `hse_rootcause` | Choice hse_rootcause | No | السبب الجذري بعد التحقيق. |
| `hse_rootcausenotes` | Multiline 4000 | No | تفاصيل التحقيق والسبب الجذري. |
| `hse_closedon` | Date and Time | No | وقت الإقفال. |
| `hse_latitude` | Decimal Number | No | خط العرض من موبايل المبلّغ لو وافق. |
| `hse_longitude` | Decimal Number | No | خط الطول. |
| `hse_photos` | File | No | صور المكان. عمود File مش Image، لأن الـ File بياخد أكتر من ملف، وده اللي بتحتاجه في التحقيق. |

### hse_personinvolved — شخص متأثر

صف لكل شخص اتأثر. البلاغ اللي فيه 3 مصابين مش بلاغ واحد بشخص واحد.

| العمود | النوع | مطلوب | ليه موجود |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | اسم وصفي قصير (مثال: فني كهربا - وردية ب). العمود الأساسي. |
| `hse_incident` | Lookup -> hse_incident | Yes | البلاغ اللي الشخص ده تابع له. |
| `hse_personname` | Text 100 | No | الاسم الكامل. خد بالك: ده بيانات شخصية، وليه صلاحيات مختلفة عن باقي الجدول. |
| `hse_role` | Choice hse_personrole | No | موظف / مقاول / زائر / سائق. المقاولين غالباً بيغيبوا من الإحصائيات، فخليها موجودة. |
| `hse_bodypart` | Choice hse_bodypart | No | عضو الجسم المصاب. |
| `hse_injurytype` | Choice hse_injurytype | No | نوع الإصابة. |
| `hse_treatment` | Choice hse_treatment | No | نوع العلاج اللي اتلقاه. |
| `hse_dayslost` | Whole number | No | أيام الغياب لهذا الشخص تحديداً. |
| `hse_returntowork` | Date Only | No | تاريخ العودة للعمل. |

### hse_correctiveaction — إجراء تصحيحي

كل إجراء ليه مالك وميعاد ودليل. من غير الجدول ده النظام بيبقى أرشيف بلاغات مش نظام سلامة.

| العمود | النوع | مطلوب | ليه موجود |
|---|---|---|---|
| `hse_title` | Text 200 | Yes | الإجراء المطلوب بجملة واحدة تبدأ بفعل. العمود الأساسي. |
| `hse_incident` | Lookup -> hse_incident | Yes | البلاغ اللي الإجراء ده ناتج عنه. |
| `hse_actiontype` | Choice hse_actiontype | Yes | هندسي / إداري / مهمات وقاية / تدريب / إجراء مكتوب. هرمية الضوابط مش رفاهية. |
| `hse_priority` | Choice hse_priority | Yes | Low / Medium / High / Critical. |
| `hse_owneremail` | Text (Email) 200 | Yes | اللي هينفّذ. لازم يكون شخص واحد، مش إدارة. |
| `hse_ownername` | Text 100 | No | اسم المالك للعرض في القوايم. |
| `hse_duedate` | Date Only | Yes | الميعاد المتفق عليه. |
| `hse_status` | Choice hse_actionstatus | Yes | Open / In progress / Completed / Verified closed / Reopened / Cancelled. |
| `hse_completedon` | Date and Time | No | وقت ما المالك قال خلص. |
| `hse_completionnotes` | Multiline 2000 | No | إيه اللي اتعمل بالظبط. |
| `hse_evidence` | File | No | دليل: صورة، محضر تدريب، فاتورة. من غير دليل الإجراء كلام. |
| `hse_verifiedbyemail` | Text (Email) 200 | No | مين أكد إن الإجراء اتنفذ فعلاً. |
| `hse_verifiedon` | Date and Time | No | وقت التأكيد. |
| `hse_verificationnotes` | Multiline 2000 | No | ملاحظات التأكيد أو سبب الرفض. |
| `hse_lastremindedon` | Date and Time | No | آخر مرة الأتمتة نبّهت المالك. بيمنع 5 إيميلات في نفس اليوم. |

### hse_exposurehours — ساعات التعرض الشهرية

من غير ساعات العمل مش ممكن تحسب LTIFR ولا TRIR، وكل الأرقام هتبقى بلا معنى. صف لكل موقع في الشهر.

| العمود | النوع | مطلوب | ليه موجود |
|---|---|---|---|
| `hse_name` | Text 100 | Yes | وصف الصف (مثال: الإسكندرية - يناير 2026). العمود الأساسي. |
| `hse_site` | Lookup -> hse_site | Yes | الموقع. |
| `hse_month` | Date Only | Yes | أول يوم في الشهر. |
| `hse_hoursworked` | Whole number | Yes | ساعات العمل الفعلية للموظفين. |
| `hse_contractorhours` | Whole number | No | ساعات المقاولين منفصلة، عشان تقدر تقرر تدخلهم في الحساب ولا لأ. |
| `hse_headcount` | Whole number | No | متوسط عدد العاملين. مفيد في مؤشر الإبلاغ لكل 100 عامل. |

## قوايم الاختيار (Global Choices)

اعمل كل واحدة من دول مرة واحدة كـ **Choice** عام في نفس الـ Solution، وبعدها اربط الأعمدة بيها. القيم مكتوبة بترتيب العرض المقترح.

| قائمة الاختيار | القيم |
|---|---|
| `hse_role` | Reporter / Supervisor / HSE officer / Manager |
| `hse_incidenttype` | Incident / Near miss / Unsafe act / Unsafe condition |
| `hse_severity` | Near miss / First aid / Medical treatment / Lost time / Permanent or fatal |
| `hse_hazardcategory` | Struck by or against / Caught in or between / Fall from height / Slip trip or fall same level / Manual handling / Chemical exposure / Electrical / Hot work or fire / Confined space / Lifting operations / Vehicle or mobile plant / Pressure release / Ergonomic / Environment or housekeeping / Other |
| `hse_incidentstatus` | New / Triage / Investigating / Actions open / Awaiting verification / Closed / Rejected |
| `hse_rootcause` | Not determined / Human behaviour / Equipment or material / Procedure or method / Environment or conditions / Management system |
| `hse_personrole` | Employee / Contractor / Visitor / Driver / Other |
| `hse_bodypart` | Head / Eye / Face / Hand or finger / Arm / Torso / Back / Leg / Foot / Multiple / Not applicable |
| `hse_injurytype` | No injury / Cut or laceration / Bruise or contusion / Sprain or strain / Fracture / Burn / Chemical exposure / Amputation / Other |
| `hse_treatment` | None / First aid / Medical treatment / Hospital / Lost time |
| `hse_actiontype` | Engineering control / Administrative control / PPE / Training / Procedure or document / Inspection or audit / Other |
| `hse_priority` | Low / Medium / High / Critical |
| `hse_actionstatus` | Open / In progress / Completed / Verified closed / Reopened / Cancelled |

**ملاحظة تقنية مهمة:** ترتيب القيم هو اللي بيحدد الرقم اللي بيتخزن جوه Dataverse لكل قيمة. متغيّرش ترتيب القيم بعد ما تبدأ تسجّل بيانات حقيقية، لأن التغيير بيخلط البيانات القديمة. وعشان كده كل شروط Power Automate في الحزمة دي بتقارن **النص** (`Value`) مش الرقم.

## أعمدة النظام اللي هتلاقيها في كل جدول

مش بتعملها بإيدك، وبتظهر في Power BI وهتلاقيها في القوايم. متحاولش تعدّلها:

| العمود | معناه | بتستخدمه في إيه |
|---|---|---|
| `Created On` | وقت إنشاء الصف | حساب زمن الإغلاق، وترتيب البلاغات |
| `Modified On` | آخر تعديل | تعرف البلاغ اللي ساكن من غير حركة |
| `Owner` | مالك الصف (مستخدم أو فريق) | لو حوّلت الحل لـ model-driven بعدين |
| `Status` / `Status Reason` | حالة النظام (نشط/غير نشط) | مش نفس `hse_status` بتاعك. اتلغبط بينهم = بلاغات مختفية |
| `Row version` | رقم نسخة داخلي | مش محتاجه في الحل ده |

## الحدود والحجم

- بيئة المطوّر: **2 جيجا** قاعدة بيانات و**750** تشغيل أتمتة في الشهر، وده من توثيق مايكروسوفت (الرابط في VERIFICATION). الصور بتاكل من الـ 2 جيجا، فحدّد حجم الملف في عمود `hse_photos` (5 ميجا مثلاً) من الأول.
- 750 تشغيل في الشهر كافية للتجربة: 4 أتمتة على 50 بلاغ = حوالي 200 تشغيل. مش كافية لموقع شغال فعلي.
- الحل ده مش مبني للإنتاج على بيئة مجانية، وده مكتوب في الدليل في مكانه.

## اللي مش موجود بالقصد

عشان متتوقعش حاجة مش هنا:

- **مفيش جدول تصاريح عمل ولا تفتيشات ولا JSA.** دي سيناريوهات تانية في المستودع، ولكل واحدة مخططها.
- **مفيش محرك SLA.** التحقيق ليه ميعاد، بس مفيش تصعيد تلقائي لو الميعاد فات (التصعيد موجود للإجراءات التصحيحية بس).
- **مفيش ترجمة للقيم المخزنة.** القيم إنجليزية والتطبيق عربي.
- **مفيش جدول مرفقات عام.** الصور على البلاغ وعلى الإجراء بس.
- **مفيش تكامل مع نظام رواتب أو تأمين طبي.** الإصابات بتتسجل، بس مفيش بيانات مطالبات.
