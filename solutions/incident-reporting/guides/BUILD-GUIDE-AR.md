# دليل البناء من الصفر

الدليل ده بيمشي معاك خطوة خطوة لحد ما يبقى عندك نظام حوادث شغال: جداول، تطبيق موبايل، أربع مسارات أتمتة، ولوحة مؤشرات. مكتوب لمبتدئ خالص، ومكتوب بالظبط زي ما هو، من غير "هتلاقي زر كذا في مكان ما".

**قبل أي حاجة، اقرأ [`ENVIRONMENT-AND-COSTS-AR.md`](ENVIRONMENT-AND-COSTS-AR.md).** ملخصه في سطرين: بيئة المطوّر المجانية ما بقتش بتتعمل تلقائياً من نوفمبر 2026، والطريق المجاني الحالي هو **تجربة Power Apps لمدة 30 يوم**.

> ### اقرأ ده قبل ما تبدأ
>
> **مفيش حاجة في الحل ده اتشغلت على بيئة Power Platform حقيقية.** الجداول والقواعد والمسارات والمقاييس مكتوبة ومراجعة سطر بسطر، ومبنية على توثيق مايكروسوفت الرسمي، لكن محدش بنى الحل ده من أوله لآخره على تينانت. يعني:
>
> - المعادلات ممكن تحتاج تصحيح اسم أو نوع أول مرة تلصقها. الدليل بيقولك تعمل إيه.
> - الخطوات نفسها (أسماء الأزرار، ترتيب القوايم) متحقق منها من التوثيق، ومش متحقق منها بالتنفيذ.
> - **اللي متحقق منه بالتوثيق واللي لأ، متسجل واحد واحد في [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md).**
>
> لو بنيته وطلع غلط، افتح Issue. ده أنفع حاجة تقدمها للمستودع دلوقتي.

## إيه اللي هتبنيه

خمس طبقات، كل واحدة بتشتغل لوحدها وتكمّل اللي قبلها:

1. **البيانات (Dataverse):** 6 جداول.
2. **الشاشة (Power Apps):** تطبيق canvas واحد بثمان شاشات.
3. **الأتمتة (Power Automate):** 4 مسارات.
4. **التحليل (Power BI):** نموذج + مقاييس + 4 صفحات.
5. **المشاركة (Security roles):** مين يشوف إيه.

## الوقت المتوقع

| الجلسة | اللي هتعمله | الوقت |
|---|---|---|
| 0 | تقرا الحزمة كلها وتفهم الشكل | 30 دقيقة |
| 1 | البيئة + الجداول + القوايم | 90 دقيقة |
| 2 | التطبيق | ساعتين |
| 3 | المسارات الأربعة | 75 دقيقة |
| 4 | لوحة Power BI | ساعة |
| 5 | المشاركة والاختبار النهائي | 45 دقيقة |

حوالي **7 ساعات**، موزعة على 3-4 جلسات. متحاولش تخلصها في يوم واحد، لأن أول جلسة بتخلص وهتنسى نص التفاصيل.

## اللي محتاجه

- كمبيوتر ويندوز (Power BI Desktop ويندوز بس).
- إيميل شغل أو مدرسة. لو ماعندكش، شاشة التسجيل بتعمل حساب Microsoft Entra مجاني.
- موبايل لو عايز تجرب التطبيق زي ما العامل هيستخدمه (اختياري، بس بيوفر وقت).
- **مش محتاج** كارت ولا ترخيص للجلسات من 1 لـ 5.

---

# الجلسة 1: البيئة والجداول

## 1.1 اعمل البيئة

1. افتح `https://powerapps.com` واضغط **Try free** (أو **Start free**).
2. اكتب إيميل الشغل، وكمّل التسجيل. لو إيميلك مش إيميل شغل، هيطلب منك تعمل حساب Entra مجاني — كمّله.
3. لما تدخل، من فوق على اليمين فيه **محدد البيئة**. اختار بيئة التجربة بتاعتك.
4. **اتأكد إنك في البيئة الصح** في كل خطوة بعد كده. لو لقيت نفسك بتعمل جداول ومش لاقيها، السبب في 90% من الحالات إنك في بيئة تانية.

> **نقطة ترخيص:** لو ظهرت رسالة إن التجربة خلصت أو إن الحساب مش عليه ترخيص، راجع ملف البيئة والتكاليف. متكملش وانت بتدور في المتصفح.

## 1.2 اعمل Solution و Publisher

الحل (Solution) هو الصندوق اللي كل حاجة بتتحط فيه، وبدونه مش هتقدر تعمل export ولا تنقل شغلك.

1. من القايمة الشمال: **Solutions** ← **New solution**.
2. **Display name:** `HSE Incident Reporting`
3. **Name:** `HSEIncidentReporting`
4. **Publisher:** اضغط **New publisher** واملأ:
   - **Display name:** `HSE`
   - **Name:** `HSE`
   - **Prefix:** `hse` ← **ده أهم حقل في الصفحة كلها.** كل جدول وكل عمود هيبدأ بـ `hse_`. لو غيّرته، كل المعادلات في الحزمة هتتكسر.
5. **Version:** `1.0.0.0`
6. **Save**، وبعدها **Create**.
7. بعد ما الحل يتعمل، اضغط عليه واختار **Set as preferred solution**. من هنا ورايح، أي حاجة بتعملها بتتحط جواه تلقائياً.

## 1.3 اعمل قوايم الاختيار العامة

قبل الجداول، لأن الجداول بتستخدمها. من جوه الحل: **New** ← **More** ← **Choice**.

اعمل القوايم دي، كل واحدة بنفس الاسم اللي في العمود الأول:

| اسم القايمة | القيم |
|---|---|
| `hse_role` | Reporter, Supervisor, HSE officer, Manager |
| `hse_incidenttype` | Incident, Near miss, Unsafe act, Unsafe condition |
| `hse_severity` | Near miss, First aid, Medical treatment, Lost time, Permanent or fatal |
| `hse_hazardcategory` | Struck by or against, Caught in or between, Fall from height, Slip trip or fall same level, Manual handling, Chemical exposure, Electrical, Hot work or fire, Confined space, Lifting operations, Vehicle or mobile plant, Pressure release, Ergonomic, Environment or housekeeping, Other |
| `hse_incidentstatus` | New, Triage, Investigating, Actions open, Awaiting verification, Closed, Rejected |
| `hse_rootcause` | Not determined, Human behaviour, Equipment or material, Procedure or method, Environment or conditions, Management system |
| `hse_personrole` | Employee, Contractor, Visitor, Driver, Other |
| `hse_bodypart` | Head, Eye, Face, Hand or finger, Arm, Torso, Back, Leg, Foot, Multiple, Not applicable |
| `hse_injurytype` | No injury, Cut or laceration, Bruise or contusion, Sprain or strain, Fracture, Burn, Chemical exposure, Amputation, Other |
| `hse_treatment` | None, First aid, Medical treatment, Hospital, Lost time |
| `hse_actiontype` | Engineering control, Administrative control, PPE, Training, Procedure or document, Inspection or audit, Other |
| `hse_priority` | Low, Medium, High, Critical |
| `hse_actionstatus` | Open, In progress, Completed, Verified closed, Reopened, Cancelled |

**متغيّرش ترتيب القيم بعد ما تسجل بيانات.** الترتيب هو الرقم اللي بيتخزن، وتغييره بيخلط البيانات القديمة.

## 1.4 اعمل الجداول

الترتيب مهم: `hse_site` الأول، لأنه اللي عليه Lookups في الباقي.

### جدول 1: `hse_site`

من جوه الحل: **New** ← **Table** ← **Table** (مش "Start from blank table" لو ظهرت).

1. **Display name:** `Site`
2. **Plural name:** `Sites`
3. **Primary column display name:** `hse_name` (ده اللي هيظهر في القوايم المنسدلة)
4. في تبويب **Properties** (أو Advanced)، **Schema name** لازم يبقى `hse_site`. لو مش كده، عدّله.
5. **Save**، وبعدها من تبويب **Columns** ← **New column** للأعمدة دي:

| العمود | النوع | مطلوب | ملاحظات |
|---|---|---|---|
| `hse_code` | Text ← Single line ← Max length 20 | آه | كود الموقع |
| `hse_city` | Text ← 100 | لأ | المدينة |
| `hse_manageremail` | Text ← Format: Email | لأ | إيميل مدير الموقع، بيستخدمه مسار التصعيد |
| `hse_isactive` | Yes/No ← Default: Yes | آه | اقفل بدل ما تمسح |

### جدول 2: `hse_team`

نفس الخطوات، **Display name:** `Team member`، **Plural:** `Team members`، **Primary column:** `hse_name`، **Schema:** `hse_team`.

| العمود | النوع | مطلوب |
|---|---|---|
| `hse_email` | Text ← Format: Email | آه |
| `hse_role` | Choice ← **Use existing choice** ← `hse_role` | آه |
| `hse_site` | Lookup ← Related table: `hse_site` | لأ |
| `hse_isactive` | Yes/No ← Default Yes | آه |

### جدول 3: `hse_incident` (الجدول الرئيسي)

**Display name:** `Incident or near miss`، **Plural:** `Incidents`، **Primary column:** `hse_title` (Text، 200)، **Schema:** `hse_incident`.

| العمود | النوع | مطلوب | ملاحظات |
|---|---|---|---|
| `hse_number` | **Autonumber** | آه | الصيغة: `INC-{DATETIMEUTC:yyyy}-{SEQNUM:4}`، Seed: `1000` |
| `hse_type` | Choice ← `hse_incidenttype` | آه | |
| `hse_severity` | Choice ← `hse_severity` | آه | |
| `hse_category` | Choice ← `hse_hazardcategory` | آه | |
| `hse_occurredon` | Date and Time ← Format: Date and time | آه | وقت الحادث |
| `hse_site` | Lookup ← `hse_site` | آه | |
| `hse_area` | Text ← 100 | لأ | |
| `hse_description` | Multiline text ← 4000 | آه | |
| `hse_immediateaction` | Multiline text ← 2000 | لأ | |
| `hse_personsaffected` | Whole number ← Default 0 | لأ | |
| `hse_losttime` | Yes/No ← Default No | لأ | |
| `hse_dayslost` | Whole number ← Default 0 | لأ | |
| `hse_isrecordable` | Yes/No ← Default No | لأ | |
| `hse_reporteremail` | Text ← Format: Email | آه | |
| `hse_reportername` | Text ← 100 | لأ | |
| `hse_reporterphone` | Text ← Format: Phone | لأ | |
| `hse_reportedon` | Date and Time | آه | |
| `hse_status` | Choice ← `hse_incidentstatus` | آه | Default: `New` |
| `hse_triagedbyemail` | Text ← Email | لأ | |
| `hse_triagedon` | Date and Time | لأ | |
| `hse_investigationduedate` | Date Only | لأ | |
| `hse_rootcause` | Choice ← `hse_rootcause` | لأ | Default: `Not determined` |
| `hse_rootcausenotes` | Multiline ← 4000 | لأ | |
| `hse_closedon` | Date and Time | لأ | |
| `hse_latitude` | Decimal Number ← 5 منازل | لأ | |
| `hse_longitude` | Decimal Number ← 5 منازل | لأ | |
| `hse_photos` | **File** ← Max file size: 5 MB | لأ | مش Image، والسبب في `../data/SCHEMA.md` |

### جدول 4: `hse_personinvolved`

**Display:** `Person involved`، **Plural:** `People involved`، **Primary:** `hse_name` (100)، **Schema:** `hse_personinvolved`.

| العمود | النوع | مطلوب |
|---|---|---|
| `hse_incident` | Lookup ← `hse_incident` | آه |
| `hse_personname` | Text ← 100 | لأ |
| `hse_role` | Choice ← `hse_personrole` | لأ |
| `hse_bodypart` | Choice ← `hse_bodypart` | لأ |
| `hse_injurytype` | Choice ← `hse_injurytype` | لأ |
| `hse_treatment` | Choice ← `hse_treatment` | لأ |
| `hse_dayslost` | Whole number | لأ |
| `hse_returntowork` | Date Only | لأ |

### جدول 5: `hse_correctiveaction`

**Display:** `Corrective action`، **Plural:** `Corrective actions`، **Primary:** `hse_title` (200)، **Schema:** `hse_correctiveaction`.

| العمود | النوع | مطلوب |
|---|---|---|
| `hse_incident` | Lookup ← `hse_incident` | آه |
| `hse_actiontype` | Choice ← `hse_actiontype` | آه |
| `hse_priority` | Choice ← `hse_priority` | آه |
| `hse_owneremail` | Text ← Email | آه |
| `hse_ownername` | Text ← 100 | لأ |
| `hse_duedate` | Date Only | آه |
| `hse_status` | Choice ← `hse_actionstatus` | آه |
| `hse_completedon` | Date and Time | لأ |
| `hse_completionnotes` | Multiline ← 2000 | لأ |
| `hse_evidence` | File ← 5 MB | لأ |
| `hse_verifiedbyemail` | Text ← Email | لأ |
| `hse_verifiedon` | Date and Time | لأ |
| `hse_verificationnotes` | Multiline ← 2000 | لأ |
| `hse_lastremindedon` | Date and Time | لأ |

### جدول 6: `hse_exposurehours`

**Display:** `Exposure hours`، **Plural:** `Exposure hours`، **Primary:** `hse_name` (100)، **Schema:** `hse_exposurehours`.

| العمود | النوع | مطلوب |
|---|---|---|
| `hse_site` | Lookup ← `hse_site` | آه |
| `hse_month` | Date Only | آه |
| `hse_hoursworked` | Whole number | آه |
| `hse_contractorhours` | Whole number | لأ |
| `hse_headcount` | Whole number | لأ |

## 1.5 العلاقات

الـ Lookups اللي عملتها **هي** العلاقات. متعملش حاجة زيادة. بس اتأكد من **Relationships** في كل جدول إن كل Lookup بيشاور على الجدول الصح.

## 1.6 بيانات البداية

سيبك من الاستيراد دلوقتي. **الطريقة الأضمن: دخلها بإيدك.**

1. في `hse_site`: 3 مواقع (اسم، كود، مدينة، إيميل مدير).
2. في `hse_team`: نفسك + زميل + مدير. **إيميلك لازم يكون موجود بدور `Supervisor`** عشان تشوف شاشة المراجعة وانت بتجرب.
3. في `hse_exposurehours`: صف واحد لكل موقع للشهر اللي فات. من غيرهم لوحة Power BI هتقول `LTIFR` فاضي، وده سلوك صح مش خطأ.

في `../data/sample/` فيه ملفات CSV بنفس الأعمدة لو حبيت تستورد. **الاستيراد فيه Lookup محتاج ربط يدوي** في المعالج، وده الجزء اللي بيتلخبط فيه المبتدئين، ومش متحقق هنا.

## 1.7 اختبار نهاية الجلسة

- [ ] الست جداول موجودة جوه الحل، وكلها بادئة `hse_`.
- [ ] كل قوايم الاختيار موجودة في الحل، ومربوطة بالأعمدة.
- [ ] عندك 3 مواقع و3 أعضاء فريق على الأقل.
- [ ] إيميلك في `hse_team` بدور `Supervisor`.

---

# الجلسة 2: التطبيق

## 2.1 اعمل التطبيق

1. من جوه الحل: **New** ← **App** ← **Canvas app** ← Format: **Phone** ← Create.
2. سمّيه `HSE Field` واحفظه.
3. من الشمال **Data** ← **Add data** ← `hse_incidents`, `hse_correctiveactions`, `hse_sites`, `hse_team`. (أسماء الجمع دي هي اللي Power Apps بيستخدمها.)
4. **Settings** ← **General** ← **Data row limit** = 2000. (الافتراضي الموثّق 500، والحد الأقصى 10,000. الرقم 2000 اختيار عملي.)

## 2.2 الشاشات

اعمل الشاشات بالأسماء دي بالظبط (Add ← New screen ← Blank):

`scrHome`, `scrReport`, `scrThanks`, `scrMyReports`, `scrDetail`, `scrTriage`, `scrMyActions`, `scrActionEdit`.

الاسم بيتغيّر من شجرة المكوّنات على الشمال (دبل كليك على اسم الشاشة).

## 2.3 الصق المعادلات

الملفات في [`../app/powerfx/`](../app/powerfx/)، ملف لكل شاشة، وكل سطر مكتوب فيه **اسم الأداة.الخاصية = المعادلة**.

طريقة اللصق:

1. اختار الأداة (مثلاً `btnSave`).
2. في شريط الخصائص على اليمين، دوّر على الخاصية (`OnSelect`).
3. في مربع المعادلة اللي فوق (fx bar)، الصق المعادلة.
4. **لو ظهر خطأ أحمر**، اقف على الكلمة اللي تحتها خط وشوف الرسالة. أغلب الأخطاء: اسم أداة مش موجود (ماعملتهاش)، أو عمود مش موجود (اسمه غلط).

ابدأ بـ `01-app-onstart.fx` (في `App` ← `OnStart`)، وبعدها `scrHome`، وبعدها `scrReport`، وهكذا بالترتيب.

## 2.4 الفورم: أهم جزء

`frmReport` في `scrReport`:

1. Insert ← **Edit form** ← سمّيه `frmReport`.
2. **DataSource** = `hse_incidents`، **DefaultMode** = `FormMode.New`، **Item** = `Defaults(hse_incidents)`.
3. من **Fields** على اليمين، ضيف الحقول دي بالترتيب: `hse_title`, `hse_type`, `hse_severity`, `hse_category`, `hse_site`, `hse_area`, `hse_occurredon`, `hse_description`, `hse_immediateaction`, `hse_personsaffected`, `hse_losttime`, `hse_dayslost`, `hse_photos`.
4. `hse_photos` هيعمل **Attachments control** تلقائياً. **سيبها جوه الفورم**، لأن الرفع مش بيشتغل بره الفورم.
5. الحقول المخفية (`hse_reporteremail`, `hse_reportername`, `hse_reportedon`, `hse_status`, `hse_latitude`, `hse_longitude`): ضيفها كـ cards وخلّي **Visible = false** على الكارت نفسه، واملأ قيمها زي ما مكتوب في الملف.
6. غيّر نص اللابل بتاع كل كارت للعربي (مثلاً `hse_title` ← «عنوان البلاغ»).

## 2.5 جرّب

1. **Preview** (F5) ← سجّل بلاغ كامل بخطورة `Near miss`.
2. اتأكد إن البلاغ ظهر في `hse_incident` في Dataverse، وإن `hse_number` اتولد، وإن `hse_status` = `New`.
3. جرّب تسجّل بلاغ من غير عنوان: لازم الزر يبقى معطّل أو تظهر رسالة.
4. لو عندك موبايل: نزّل **Power Apps** من المتجر، سجّل دخول بنفس الحساب، وافتح التطبيق. جرّب صورة من الكاميرا — على الموبايل ملف واحد في المرة، وده سلوك موثّق مش خطأ.

## 2.6 اختبار نهاية الجلسة

- [ ] بلاغ بيتم من التطبيق وبيظهر في Dataverse.
- [ ] الصورة بتترفع وبتتشال (جوه الفورم).
- [ ] شاشة `scrTriage` بتظهر ليك (لأنك `Supervisor` في `hse_team`).
- [ ] شاشة `scrTriage` مش ظاهرة لحد مش في الجدول.

---

# الجلسة 3: المسارات

كل التفاصيل في [`../flows/FLOWS.md`](../flows/FLOWS.md). هنا الترتيب والاختبار بس.

1. من `make.powerautomate.com`، **اتأكد من البيئة** فوق على اليمين.
2. **Create** ← **Automated cloud flow** ← سمّيه `HSE - New report notification` ← اختار المشغّل **When a row is added, modified or deleted** (Dataverse) ← **Create**.
3. اتبع خطوات المسار 1 في ملف المسارات.
4. اختبره: سجّل بلاغ بخطورة `Lost time` من التطبيق، وشوف **Run history** في المسار (28-Day run history). لو المسار ما اشتغلش، اتأكد إنه **On** وإنه في نفس بيئة البيانات.
5. كرر للمسارات 2 و3 و4.

**مهم:** المسارات في النسخة دي **من غير معالجة أخطاء**. يعني لو مسار فشل، هيفضل فاشل لحد ما حد يبص. ده مقبول وانت بتتعلم، ومش مقبول في الإنتاج.

---

# الجلسة 4: لوحة Power BI

التفاصيل في [`../powerbi/MODEL.md`](../powerbi/MODEL.md). الترتيب:

1. في مركز إدارة Power Platform: **Settings** ← **Feature** ← فعّل **TDS endpoint** للبيئة. من غيره الكونكتور مش هيشتغل.
2. نزّل **Power BI Desktop** (مجاني) وسجّل دخول بنفس الحساب.
3. **Get data** ← **Dataverse** ← اختار البيئة والجداول الستة ← **Import**.
4. في Power Query: غيّر أسماء الجداول لأسماء المخطط (`hse_incident` ... إلخ).
5. العلاقات، وبعدها `Date`، وبعدها العمودين المحسوبين، وبعدها المقاييس من `measures.dax`.
6. اعمل الصفحات الأربعة.
7. **احفظ الملف** (`.pbix`). النشر على workspace محتاج **Pro**، وده اللي بيوقف الناس هنا.

**بدون بيانات كفاية، الأرقام هتبقى صفر أو فاضية.** ده مش خطأ. دخّل 10 بلاغات من التطبيق، وصف ساعات تعرض لشهرين، وساعتها الأرقام هتبقى منطقية.

---

# الجلسة 5: المشاركة

## 5.1 أدوار الأمان في Dataverse

1. مركز إدارة Power Platform ← البيئة ← **Settings** ← **Users + permissions** ← **Security roles**.
2. انسخ دور **Basic User** وسمّيه `HSE Reporter`. ادّيه: قراءة/إنشاء/كتابة على `hse_incident`، قراءة/كتابة على `hse_correctiveaction`، قراءة على `hse_site` و`hse_team`، قراءة على `hse_exposurehours`.
3. انسخ دور تاني وسمّيه `HSE Supervisor`. زوّده: حذف على `hse_incident`، وكتابة على `hse_personinvolved`.

**ليه ده مهم:** إخفاء الشاشة مش أمان. لو المستخدم عنده صلاحية على الجدول، يقدر يوصل للبيانات من مكان تاني.

## 5.2 مشاركة التطبيق

1. افتح التطبيق في Power Apps ← **Share**.
2. ضيف الناس، وكل واحد اختار له الدور الصح.
3. ابعتلهم اللينك.

## 5.3 Power BI

المشاركة محتاجة Pro. لو مش معاك، اللوحة هتفضل على جهازك، وده كفاية إنك تتعلم وتوري شغلك في اجتماع.

---

# الاختبار النهائي

اعمل الليستة دي بالترتيب. لو كلها عدّت، عندك حل شغال.

- [ ] 1. عامل عادي بيسجّل بلاغ من الموبايل في أقل من دقيقة، وبيوصله إيميل بالرقم.
- [ ] 2. بلاغ بخطورة `Lost time` بيوصل لمدير الموقع **و** مسؤول السلامة.
- [ ] 3. المشرف بيشوف البلاغ في `scrTriage`، وبيحوّله لـ `Investigating`.
- [ ] 4. المشرف بيعمل إجراء تصحيحي بمالك وميعاد، والمالك بيوصله إيميل.
- [ ] 5. المالك بيفتح `scrMyActions`، بيرفع دليل، وبيحوّل الإجراء لـ `Completed`.
- [ ] 6. مسؤول السلامة بيوصله طلب موافقة، ولو وافق الإجراء بيبقى `Verified closed`.
- [ ] 7. لو رفض، الإجراء بيرجع `Reopened` والمالك بيوصله سبب الرفض.
- [ ] 8. لما كل إجراءات البلاغ تتأكد، البلاغ بيبقى `Awaiting verification`.
- [ ] 9. مسار التصعيد بيلاقي إجراء متأخر وبيبعت تنبيه، ومش بيبعت تاني قبل 3 أيام.
- [ ] 10. لوحة Power BI بتوري `LTIFR` و`TRIR` بأرقام منطقية بعد ما تدخل ساعات تعرض.
- [ ] 11. `Days since last lost time injury` بيتغير لما تسجّل إصابة `Lost time`.
- [ ] 12. عامل عادي مش بيشوف بلاغات غيره (اختبر بحساب تاني، متختبرش بإخفاء الشاشة).

---

# لو حصلت مشكلة

| المشكلة | السبب الغالب | الحل |
|---|---|---|
| `hse_incidents` مش معروف في المعادلة | اسم الجمع مش زي ما توقعت | شوف Data pane؛ Power Apps بيستخدم اسم الجمع |
| تحذير delegation أصفر | الفلترة على Lookup | شوف قسم delegation في `../app/APP.md` |
| Attachments control معطّل | بره فورم | حطها جوه `frmReport` |
| المسار مش بيقوم | المسار Off، أو في بيئة تانية | اتأكد من البيئة فوق على اليمين في Power Automate |
| `Get a row by ID` بيفشل | `_hse_site_value` فاضي | البلاغ اتسجل من غير موقع |
| الشرط على الخطورة عمره ما بيصح | بتقارن رقم بقيمة نصية | استخدم تعبير `coalesce` في ملف المسارات |
| Power BI: فشل تسجيل الدخول | TDS endpoint مقفول | فعّله من إعدادات البيئة |
| Power BI: أسماء جداول غريبة | لسه ما غيّرتش الأسماء | غيّرها في Power Query |
| عامل بيشوف بلاغات غيره | صلاحيات Dataverse | ظبط الأدوار، مش الشاشات |
| إيميل الموافقة مش شغال | مستخدم Guest | يدخل Power Automate ويوافق من هناك (موثّق) |

---

# بعد كده

الحل ده نقطة بداية، مش نهاية. الترتيب اللي يستحق الشغل بعده:

1. **حوّل `hse_reporteremail` لـ Lookup** لما تنتقل لتطبيق model-driven، عشان تستفيد من "Assigned to me".
2. **أضف تصعيد للتحقيقات** زي ما عملت للإجراءات. نفس النمط.
3. **صور متعددة من الكاميرا مباشرة.** الطريقة المحتملة (Patch على عمود الملف) **غير متحققة**، فاختبرها في بيئة تجربة لوحدها.
4. **العمل أوفلاين.** مهم في المواقع النائية، ومحتاج `SaveData`/`LoadData` وتصميم مختلف للشاشات.
5. **RLS في Power BI** لو كل مدير موقع المفروض يشوف موقعه بس.
6. **ALM:** صدّر الحل، وحطه في GitHub، واستخدم `powerplatform-actions` اللي في المستودع ده. عندك الأساس.

---

# المصادر

كل ادعاء تقني في الحزمة دي متسجل في [`../reference/VERIFICATION.md`](../reference/VERIFICATION.md) مع رابطه الرسمي وتاريخ التحقق. لو الدليل ده قال حاجة والتوثيق قال غيرها، التوثيق هو الصح، وافتح Issue.
