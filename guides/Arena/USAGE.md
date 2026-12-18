<div dir="rtl" align="right">

# دليل استخدام Arena Simulation

**آخر تحديث:** 18 ديسمبر 2026  
**الإصدار المستهدف:** Arena Simulation 17.

> هذا **دليل استخدام** مستقل عن [دليل تحميل وتثبيت Arena](https://github.com/talalalsultan246-cell/Arena-Simulation-Arabic-Guide/blob/main/guides/Arena/README.md).

في محاضرة يوم الأحد **25 أكتوبر 2026**، استعرض **الأستاذ الدكتور محمود الشربيني مشكوراً** واجهات Arena الأساسية وبعض طرق إنشاء نموذج أولي. يربط هذا الدليل بين واجهة **Arena Simulation 17** وبين مثال **Call Center Problem** الوارد في **Chapter 2: Simulation Examples = الفصل الثاني: أمثلة المحاكاة**.


## المحتويات

1. [الواجهة الرئيسية](#arena-use-01)
2. [File](#arena-use-02)
3. [Home](#arena-use-03)
4. [Animate](#arena-use-04)
5. [Draw](#arena-use-05)
6. [Run](#arena-use-06)
7. [View](#arena-use-07)
8. [Tools](#arena-use-08)
9. [Discrete Processing](#arena-use-10)
10. [مصطلحات واجهة Arena](#arena-use-glossary)
    - [أساسيات بناء النموذج — Chapter 3](#arena-use-ch3)
11. [مثال Call Center من Chapter 2](#arena-use-12)
12. [تنفيذ المثال داخل Arena](#arena-use-13)
13. [تشغيل النموذج وقراءة النتائج](#arena-use-14)
    - [الإحصاءات ومقارنة السيناريوهات — Chapter 3](#arena-use-ch3-outputs)
14. [الأوامر السريعة](#arena-use-shortcuts)
15. [مصادر البرنامج](#arena-use-15)

---

<a id="arena-use-01"></a>
## 1. الواجهة الرئيسية — Home

<div align="center"><img src="images/01_Home_Arena17.jpg" width="96%" alt="Arena 17 Home interface with six red numbered areas"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>Home = التبويب الرئيسي:</strong> أدوات تحرير نموذج المحاكاة والتحكم في عرضه وربط الوحدات.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Project Bar = لوحة المشروع:</strong> تعرض مجموعات الوحدات التي تستخدم في إنشاء النموذج.</p>
<p dir="rtl" align="right"><strong>(3)</strong> <strong>Model Window = نافذة النموذج:</strong> المساحة البيضاء التي تسحب إليها الوحدات وترسم فيها تسلسل العمليات.</p>
<p dir="rtl" align="right"><strong>(4)</strong> <strong>Spreadsheet View = عرض الجداول:</strong> إدخال خصائص الوحدات والموارد ومراجعتها.</p>
<p dir="rtl" align="right"><strong>(5)</strong> <strong>Animate Bar = لوحة الحركة:</strong> تعرض عناصر الحركة مثل Queues وResources وEntity Pictures.</p>
<p dir="rtl" align="right"><strong>(6)</strong> <strong>Connect = توصيل الوحدات:</strong> ترسم مسار انتقال الكيان من وحدة إلى أخرى.</p>

---

<a id="arena-use-02"></a>
## 2. File — الملفات والحفظ

- **New = جديد:** إنشاء نموذج.
- **Open = فتح:** فتح نموذج محفوظ.
- **Save / Save As = حفظ / حفظ باسم:** حفظ نموذج Arena بامتداد .doe.

---

<a id="arena-use-03"></a>
## 3. Home — أدوات بناء النموذج

<div align="center"><img src="images/01_Home_Arena17.jpg" width="96%" alt="Arena 17 Home tab and red highlighted Connect button"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>Home:</strong> التبويب الرئيسي.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Project Bar:</strong> اختيار وحدات المحاكاة من اللوحة اليسرى.</p>
<p dir="rtl" align="right"><strong>(3)</strong> <strong>Model Window:</strong> سحب الوحدات إلى منطقة بناء النموذج.</p>
<p dir="rtl" align="right"><strong>(4)</strong> <strong>Spreadsheet View:</strong> تعديل البيانات والخصائص.</p>
<p dir="rtl" align="right"><strong>(5)</strong> <strong>Animate Bar:</strong> عرض عناصر الحركة.</p>
<p dir="rtl" align="right"><strong>(6)</strong> <strong>Connect:</strong> ربط مخرج الوحدة الأولى بمدخل الوحدة التالية.</p>

**مثال سريع:** اسحب Create ثم Process ثم Dispose إلى Model Window، واستخدم Connect لتوصيلها بالترتيب.

---

<a id="arena-use-04"></a>
## 4. Animate — عرض الحركة

<div align="center"><img src="images/02_Animate_Arena17.jpg" width="96%" alt="Arena 17 Animate tab with three numbered red highlights"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>Animate:</strong> التبويب المخصص لعناصر عرض الحركة.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Status / Waiting / Queue / Resource:</strong> مجموعات لعرض الحالة والطوابير والموارد أثناء المحاكاة.</p>
<p dir="rtl" align="right"><strong>(3)</strong> <strong>Animate Bar:</strong> القائمة اليمنى التي تجمع عناصر الحركة مثل Levels وQueues وResources.</p>

في نموذج Call Center يمكن إظهار حالة الموظفين وعدد المكالمات المنتظرة أثناء التشغيل.

---

<a id="arena-use-05"></a>
## 5. Draw — الرسم

<div align="center"><img src="images/03_Draw_Arena17.jpg" width="96%" alt="Arena 17 Draw tab with three numbered highlights"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>Draw:</strong> تبويب رسم العناصر التوضيحية.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Line / Fill / Text / Shapes:</strong> رسم الخطوط والأشكال وإضافة النصوص وتنسيقها.</p>
<p dir="rtl" align="right"><strong>(3)</strong> <strong>Model Window:</strong> المكان الذي تظهر فيه الرسوم إلى جانب وحدات النموذج.</p>

استخدم Text لإضافة عنوان Call Center أعلى الرسم. خطوط Draw للتوضيح؛ أما توصيل مسار المكالمات فيتم بواسطة Connect.

---

<a id="arena-use-06"></a>
## 6. Run — التشغيل

<div align="center"><img src="images/04_Run_Arena17.jpg" width="96%" alt="Arena 17 Run tab with three numbered highlights"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>Run:</strong> تبويب تشغيل المحاكاة.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Go / Pause / Stop / Check Model / Review Errors:</strong> بدء التشغيل والتحكم به وفحص الأخطاء.</p>
<p dir="rtl" align="right"><strong>(3)</strong> <strong>Debug / Visualization:</strong> أدوات متابعة المحاكاة والعناصر المتحركة.</p>

**Run → Setup** يفتح إعدادات التشغيل مثل Replication Length وNumber of Replications.

---

<a id="arena-use-07"></a>
## 7. View — العرض

<div align="center"><img src="images/05_View_Arena17.jpg" width="96%" alt="Arena 17 View tab with three numbered highlights"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>View:</strong> تبويب إعدادات العرض.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Zoom In / Zoom Out / Zoom Factor:</strong> تكبير نموذج المحاكاة وتصغيره.</p>
<p dir="rtl" align="right"><strong>(3)</strong> <strong>Views / Project Bar / Status Bar / Animate Bar:</strong> إظهار مناطق البرنامج وتنظيم طريقة العرض.</p>

---

<a id="arena-use-08"></a>
## 8. Tools — الأدوات

<div align="center"><img src="images/06_Tools_Arena17_no3.svg" width="96%" alt="Arena 17 Tools tab with two numbered highlights"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>Tools:</strong> تبويب الأدوات المساعدة.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Object Transfer to Arena:</strong> أداة ضمن مجموعة الربط والتكامل الموجودة يسار الشريط.</p>

من هذا التبويب يمكن الوصول إلى أدوات مثل Input Analyzer وModel Report حسب الأدوات الظاهرة في الشاشة.

---

<a id="arena-use-10"></a>
## 9. Discrete Processing — وحدات بناء النموذج

<div align="center"><img src="images/07_Discrete_Processing_Arena17.jpg" width="96%" alt="Arena 17 Discrete Processing module panel numbered 1 to 4"/></div>

**الأرقام في الصورة:**

<p dir="rtl" align="right"><strong>(1)</strong> <strong>Discrete Processing:</strong> اللوحة التي تضم وحدات مسار الكيانات.</p>
<p dir="rtl" align="right"><strong>(2)</strong> <strong>Create:</strong> إنشاء المكالمات أو الكيانات عند وصولها.</p>
<p dir="rtl" align="right"><strong>(3)</strong> <strong>Process:</strong> تنفيذ عملية الخدمة. يمكنها أن تحجز موردًا وتؤخر الكيان وتحرره حسب إعداد Action.</p>
<p dir="rtl" align="right"><strong>(4)</strong> <strong>Dispose:</strong> إنهاء مسار الكيان بعد اكتمال الخدمة.</p>

تحتوي اللوحة أيضًا على وحدات **Seize = حجز مورد**، **Delay = وقت الخدمة**، **Release = تحرير مورد**. في التطبيق أدناه تنفذ وحدة **Process** العمليات الثلاث بإعداد **Seize Delay Release**، وتختار زمن الخدمة وفق الموظف الذي حجزته المكالمة.

---

<a id="arena-use-glossary"></a>
## 10. مصطلحات واجهة Arena

| English | العربية |
|---|---|
| **Home** | التبويب الرئيسي |
| **Animate** | عرض الحركة |
| **Draw** | الرسم |
| **Run** | التشغيل |
| **View** | العرض |
| **Tools** | الأدوات |
| **Project Bar** | لوحة المشروع |
| **Model Window** | نافذة بناء النموذج |
| **Spreadsheet View** | عرض البيانات والخصائص |
| **Animate Bar** | لوحة الحركة |
| **Discrete Processing** | لوحة وحدات العمليات |
| **Create** | إنشاء كيان |
| **Seize** | حجز مورد |
| **Delay** | تنفيذ تأخير زمني |
| **Release** | تحرير مورد |
| **Process** | تنفيذ عملية |
| **Dispose** | إخراج الكيان من النموذج |
| **Resource** | مورد |
| **Set** | مجموعة موارد |
| **Save Attribute** | حفظ خاصية على الكيان |
| **Connect** | توصيل الوحدات |
| **Check Model** | فحص النموذج |
| **Setup** | إعدادات التشغيل |
| **Go** | بدء التشغيل |
| **Reports** | تقارير النتائج |

---


<a id="arena-use-ch3"></a>
## 10.1. أساسيات بناء النموذج — Chapter 3: Guided Tour of Arena

هذا القسم يربط مفاهيم الفصل الثالث من كتاب *Simulation with Arena* (Kelton et al., 2024) بالتطبيق الفعلي في Arena 17. الكتاب يشرح الإصدار 16.2، ولذلك قد تختلف مواضع بعض الأدوات في إصدار 17. الصور السابقة في هذا الدليل مأخوذة من شرح Arena 17.0.01. النص التالي شرح عربي أصلي مستند إلى الأفكار التعليمية؛ لا يتضمن إعادة نشر عرض الناشر.

### أ. ما الفرق بين Flowchart Modules وData Modules؟

| العنصر | طريقة الاستخدام | أمثلة |
|---|---|---|
| **Flowchart Modules** (وحدات مسار العمليات) | تُسحب إلى نافذة النموذج وتُربط بأسهم Connect لتمرير الكيانات | Create، Process، Assign، Decide، Dispose |
| **Data Modules** (وحدات تعريف البيانات) | اخترها من Project Bar وعدّل الصفوف في Spreadsheet View؛ لا تُوصل بأسهم | Entity، Resource، Queue، Attribute، Variable، Schedule، Set |

يمكن تكرار وحدات المسار بأسماء مميزة، بينما يظهر لكل نوع من وحدات البيانات جدول واحد يضم عدة صفوف. استخدم أسماء وصفية متمايزة للمكونات؛ حتى يسهل ربطها من القوائم دون أخطاء.

| وحدة البيانات | وظيفتها |
|---|---|
| **Entity** | تحديد أنواع الكيانات وخصائصها العامة وصورها أثناء الحركة |
| **Resource** | تعريف الموظف أو الآلة أو المنفذ وتحديد سعته أو جدول إتاحته |
| **Queue** | تحديد قواعد الانتظار وترتيب الخدمة، مثل FIFO |
| **Attribute** | قيمة مرتبطة بكل كيان؛ مثل نوع الطلب أو وقت وصوله |
| **Variable** | قيمة مشتركة على مستوى النموذج؛ مثل عداد إجمالي |
| **Schedule** | تحديد تغيرات معدلات الوصول أو سعة الموارد مع الزمن |
| **Set** | جمع موارد أو عناصر متشابهة للاختيار بينها وفق قاعدة محددة |

لتعديل وحدة مسار استخدم النقر المزدوج على شكلها. لتعديل عدة وحدات من النوع نفسه اخترها من اللوحة ثم راجع صفوف Spreadsheet View. يمكن إظهار Expression Builder من حقول التعبيرات المتاحة للمساعدة في بناء الصيغ.

### ب. الوحدة Create — توليد الكيانات

| الحقل | كيف يُقرأ؟ |
|---|---|
| Name | اسم فريد لوحدة الوصول |
| Entity Type | نوع الشيء الذي يتحرك داخل النموذج؛ مثل Customer أو Request |
| Time Between Arrivals | الزمن الفاصل بين دفعات الوصول؛ يمكن تحديد ثابت أو توزيع احتمالي أو تعبير |
| Value / Expression | قيمة المعلمة أو التعبير؛ مثلاً متوسط التوزيع الأسي عند اختيار Random (Expo) |
| Units | وحدة الزمن: ثانية أو دقيقة أو ساعة |
| Entities per Arrival | عدد الكيانات في الدفعة الواحدة |
| Max Arrivals | الحد الأقصى لدفعات الوصول، وليس شرط انتهاء كامل المحاكاة |
| First Creation | توقيت أول وصول نسبة إلى الزمن المحاكى |

### ج. الوحدة Process — منطق الخدمة

| Action | حجز مورد (Seize) | تأخير زمني (Delay) | تحرير مورد (Release) | مثال |
|---|:---:|:---:|:---:|---|
| Seize Delay Release | ✓ | ✓ | ✓ | موظف يستقبل معاملة ويُنهيها ثم يتفرغ |
| Delay | — | ✓ | — | انتقال مستند بين مبنيين دون إشغال موظف |
| Seize Delay | ✓ | ✓ | — | حجز جهاز ثم إبقاؤه مشغولاً لمرحلة تالية |
| Delay Release | — | ✓ | ✓ | إنهاء مرحلة لاحقة وتحرير جهاز حُجز سابقاً |

**Capacity ≠ Quantity.** إذا كان لديك ثلاثة موظفين متطابقين، عرّف Resource بسعة 3. إذا احتاج كل طلب موظفاً واحداً فقط، اجعل Quantity في Process تساوي 1. عند عدم توافر الوحدات المطلوبة ينتظر الكيان في الطابور. لا تترك مورداً محجوزاً بعد خروج الكيان؛ راجع Release عند استخدام الحجز عبر عدة مراحل.

في Process يمكن اختيار Delay Type (نوع التوزيع) وUnits (وحدة الزمن) وتعريف الموارد التي تحتاجها العملية. عند الحاجة إلى عدة موارد في العملية نفسها، راجع منطق حجزها جميعاً وتأكد من توفرها. فعّل Report Statistics للحصول على مؤشرات الأداء المناسبة. في Queue اختر قاعدة الانتظار وفق النظام الحقيقي، وليس لمجرد أنها الإعداد الافتراضي.

### د. تجربة تمهيدية مستقلة: خدمة الطلبات في مكتب جامعي

هذا مثال تعليمي مقترح، وليس بيانات جامعة فعلية أو نتيجة تشغيل موثقة.

<div align="center">

```mermaid
flowchart LR
    A[Create: Requests Arrive] --> B[Process: Review Request]
    B --> C[Dispose: Requests Completed]
```

</div>

| الإعداد | القيمة المقترحة |
|---|---|
| الزمن بين الوصولات | EXPO(8) بالدقائق |
| زمن الخدمة | TRIA(3,5,7) بالدقائق |
| المورد | Clerk؛ Capacity = 1 |
| Process Action | Seize Delay Release؛ Quantity = 1 |
| الطابور | FIFO |
| طول التكرار | 480 Minutes |
| Base Time Units | Minutes |

1. أنشئ ملفاً جديداً واحفظه، ثم اسحب الوحدات الثلاث من Discrete Processing.
2. اضبط Create على وصول منفرد غير محدود خلال فترة التشغيل، مع First Creation = 0.
3. عرّف Clerk في Resource، ثم اضبط Process باسم Review Request والتوزيع الثلاثي الموضح في الجدول.
4. اربط الوحدات عبر Connect وفعّل Record Entity Statistics في Dispose.
5. اضبط Run → Settings → Setup؛ اجعل Warm-up = 0 لهذا اليوم التشغيلي المحدد، وطول التكرار 480 دقيقة. ابدأ بتكرار واحد لفحص المنطق، ثم اختر عدداً مناسباً من التكرارات المستقلة للتحليل الإحصائي.
6. استخدم Check Model ثم Go، وافتح التقرير بعد انتهاء التشغيل. لا تتوقع بالضرورة إنهاء جميع الطلبات قبل نهاية اليوم؛ قارن الداخل والخارج وWIP المتبقي.

### هـ. Animation والرسوم الحية

- من Animate اختر صورة للكيان من Entity Pictures، أو اربط Resource Picture باسم المورد. يمكن تمثيل Idle وBusy بصورتين مختلفتين.
- يعرض عنصر Queue الكيانات المنتظرة عندما تتصل الحركة بالطابور الصحيح.
- لإضافة رسم ديناميكي اختر Animate → Status → Charts → Plot (قد يختلف اسم المجموعة بحسب الإصدار). استخدم Expression Builder لاختيار متغير مناسب؛ مثلاً `NQ(Review Request.Queue)` لعدد المنتظرين لحظياً إذا كان هذا هو اسم الطابور الفعلي.
- المحور الأفقي يمثل الزمن المحاكى. اضبط مقياس المحور الرأسي حسب المقياس وحدد وحدات الزمن. يمكن حفظ البيانات اللازمة للتحليل بدلاً من الاعتماد على الرسم المرئي فقط.
- استخدم Draw لإضافة تسميات ومناطق توضيحية لا تغير منطق النموذج. استخدم View / Named Views لتنظيم مناطق نموذج كبير، وHelp عند اختلاف أسماء الخيارات.

### و. Run Setup والتحقق من النموذج

| الإعداد | المعنى |
|---|---|
| Number of Replications | عدد مرات تشغيل السيناريو بإعدادات مستقلة مناسبة |
| Replication Length | مدة المحاكاة في كل تكرار |
| Warm-up Period | مدة استبعاد بيانات البداية من جمع إحصاءات الدراسة المستقرة؛ لا تُختار اعتباطياً |
| Base Time Units | وحدة الزمن المستخدمة لتفسير النتائج |
| Hours per Day | عدد الساعات التي تمثل اليوم في إعدادات النموذج، وليس بالضرورة 24 |
| Terminating Condition | شرط منطقي لإيقاف التشغيل؛ بديل أو مكمّل لزمن نهاية محدد |

يجب تحديد آلية انتهاء مناسبة. حد الوصول وحده لا يضمن نهاية التشغيل. قبل المقارنة تحقق من الوصلات، والسعات، ووحدات الزمن، والتوزيعات، وسلوك الطوابير، ومنطق الحجز والتحرير. فحص Check Model يكشف بعض الأخطاء البرمجية، لكنه لا يثبت صحة تمثيل الواقع.

---

<a id="arena-use-12"></a>
## 11. 📞 Call Center — Aly & Bander

<div align="center">
<img src="images/call-center/call-center-banner.svg" width="96%" alt="Call Center — Aly & Bander: عنوان المثال باللون الأزرق مع رمز سماعة اتصال"/>
</div>

يمثل كل كيان (Entity) مكالمة واحدة. يبدأ الموظفان متاحين، وتبلغ سعة كل منهما مكالمة واحدة. عند وصول مكالمة، يختار Arena الموظف المتاح بحسب ترتيب المجموعة: Aly أولًا ثم Bander. إذا انشغل الاثنان، تنتظر المكالمة في طابور واحد بترتيب الوصول (FIFO).

**📘 مصدر المثال:** اعتمدنا توزيعات الفصل الثاني من ملف المحاضرة المحلي `Ch02 Simulation Examples using Excel Mah Final.pptx`: أولوية Aly في الشريحة 31، والتوزيعات في الشريحة 32، ومنطق المثال في الشريحة 33، وتجربة 100 مكالمة في الشريحة 34. لا يتوافر رابط عام موثوق للملف، ولم أتحقق من مؤلفه أو تاريخ إعداده.

**📊 بيانات المثال — Input Distributions**

| المدخل | القيم بالدقائق | الاحتمالات |
|---|---|---|
| الزمن بين وصول مكالمتين | 1، 2، 3، 4 | 0.25، 0.40، 0.20، 0.15 |
| زمن خدمة Aly | 2، 3، 4، 5 | 0.30، 0.28، 0.25، 0.17 |
| زمن خدمة Bander | 3، 4، 5، 6 | 0.35، 0.25، 0.20، 0.20 |

**🧮 دالة DISC:** تستخدم الاحتمالات التراكمية، ولذلك تصبح حدود الوصول: 0.25، 0.65، 0.85، 1.00.

---

<a id="arena-use-13"></a>
## 12. 🧩 بناء النموذج داخل Arena 17

### 🔗 الخطوة 1: سحب الوحدات وربطها

1. افتح `File → New`، ثم أظهر لوحة `Discrete Processing` من `Project Bar` على يسار الشاشة.
2. من اللوحة اليسرى اسحب `Create` إلى مساحة النموذج البيضاء (`Model Window`). ضع `Process` على يمينه، ثم `Dispose` على يمينهما.
3. اختر `Home → Connect`، ثم انقر مخرج `Create` ومدخل `Process`. كرر ذلك من `Process` إلى `Dispose`. يجب أن تظهر وصلتا Connect بين الوحدات، لأن تجاورها بصريًا لا ينقل المكالمات.
4. احفظ الملف من `File → Save As` بامتداد `.doe`.

<div align="center"><img src="images/07_Discrete_Processing_Arena17.jpg" width="86%" alt="لوحة Discrete Processing في Arena، ومنها تسحب Create وProcess وDispose"/></div>

### 📥 الخطوة 2: إعداد وصول المكالمات في Create

انقر وحدة `Create` مرتين، ثم أدخل القيم التالية. إذا ظهرت خانة `Entity Type` في نسختك، يمكن إبقاء الاسم الافتراضي `Entity 1`؛ فهو يمثل المكالمة هنا.

| الحقل | القيمة |
|---|---|
| `Name` | `Calls Arrive` |
| `Time Between Arrivals → Type` | `Expression` |
| `Expression` | `DISC(0.25,1,0.65,2,0.85,3,1,4)` |
| `Units` | `Minutes` |
| `Entities per Arrival` | `1` |
| `Max Arrivals` | `100` |
| `First Creation` | `0` |

تعني `First Creation = 0` أن أول مكالمة تصل عند بداية التشغيل. أما `Max Arrivals` فيوقف توليد مكالمات جديدة بعد المكالمة المئة، لكنه وحده لا ينهي المحاكاة.

<div align="center"><img src="images/call-center/06-create-settings.png" width="86%" alt="إعداد Create الفعلي: وصول المكالمات وتعبير DISC وعدد 100 مكالمة"/></div>

### 👥 الخطوة 3: تعريف الموظفين ومجموعة الموارد

1. من بيانات `Resource` في `Project Bar` أضف صفًا باسم `Aly`، واختر `Type = Fixed Capacity` و`Capacity = 1`.
2. أضف صفًا ثانيًا باسم `Bander`، وبالسعة نفسها. فعّل تسجيل إحصاءات الموردين.
3. من بيانات `Set` أنشئ مجموعة باسم `Support Agents` ونوع `Resource`. أضف `Aly` عضوًا أولًا، ثم `Bander` عضوًا ثانيًا. ترتيب العضوين جزء من سياسة أولوية Aly.

### ⚙️ الخطوة 4: إعداد الخدمة في Process

انقر `Process` مرتين، ثم أدخل:

| الحقل | القيمة |
|---|---|
| `Name` | `Technical Support` |
| `Action` | `Seize Delay Release` |
| `Resources → Add → Type` | `Set` |
| `Set Name` | `Support Agents` |
| `Quantity` | `1` |
| `Selection Rule` | `Preferred Order` |
| `Save Attribute` | `aAgent` |
| `Delay Type` | `Expression` |
| `Units` | `Minutes` |
| `Allocation` | `Value Added` |

اكتب في خانة `Expression` النص كاملًا:

```text
(aAgent==1)*DISC(0.30,2,0.58,3,0.83,4,1,5)+(aAgent==2)*DISC(0.35,3,0.60,4,0.80,5,1,6)
```

يحفظ `aAgent` رقم عضو المجموعة الذي حجزته المكالمة: 1 لـAly و2 لـBander. يختار التعبير توزيع زمن الخدمة الموافق له. تنفذ `Seize Delay Release` حجز الموظف، وزمن الخدمة، وتحرير الموظف في وحدة واحدة. إذا لم يتوافر موظف، تدخل المكالمة `Technical Support.Queue` وتنتظر دورها.

<div align="center"><img src="images/call-center/01-process-settings.jpg" width="86%" alt="إعداد Process: حجز موظف من مجموعة Support Agents ثم الخدمة والتحرير"/></div>

### ✅ الخطوة 5: إنهاء المكالمة ومراجعة الشكل

سمِّ وحدة `Dispose` باسم `Calls Completed`، وفعّل `Record Entity Statistics`. راجع الوصلتين واتجاههما. يصبح المسار:

```text
Calls Arrive → Technical Support → Calls Completed
```

<div align="center"><img src="images/call-center/02-model.jpg" width="86%" alt="النموذج بعد إظهار وصلتي Connect بين Calls Arrive وTechnical Support وCalls Completed"/></div>

في صورة النموذج تظهر وصلتا `Connect` الأفقيتان بين الوحدات الثلاث. أما الخط القصير الذي قد يظهر أعلى `Technical Support` في وضع التحرير وصور الجدول، فهو تمثيل بصري لطابور `Technical Support.Queue`؛ لا يمثل مسارًا إضافيًا للمكالمات. إذا غابت الوصلات عن العرض، جرّب مستوى تكبير يقارب 120% من `View → Zoom`، ثم تحقق من وجودها في وضع التشغيل. فحص `Check Model` والتشغيل المكتمل يؤكدان اتصال مسار هذا النموذج.

### 📋 ماذا يعرض الجدول أسفل مساحة الرسم؟

المساحة الشبكية تحت الرسم اسمها `Spreadsheet View`، وهي جدول إدخال خصائص النموذج، وليست تقرير النتائج. يتغير محتواها حسب العنصر أو نوع البيانات الذي تختاره. يمكن تعديل بعض الخلايا مباشرة، كما يمكن فتح نافذة الوحدة بالنقر المزدوج عليها. اسحب الحد الأفقي بين الرسم والجدول إلى أعلى إذا أردت إظهار صفوف أو أعمدة أكثر.

عند اختيار `Resource` من `Project Bar`، يظهر صف لكل موظف. في المثال يبيّن عمود `Name` الاسمين Aly وBander، و`Type` يحدد `Fixed Capacity`، و`Capacity` تساوي 1 لكل موظف. علامة `Report Statistics` تعني تسجيل إحصاءات استخدام المورد في التقرير.

<div align="center"><img src="images/call-center/04-resource-spreadsheet.jpg" width="96%" alt="Spreadsheet View أسفل الرسم عند اختيار Resource، مع صفي Aly وBander وسعة كل منهما 1"/></div>

عند اختيار `Process` يظهر صف `Technical Support`. الأعمدة `Action` و`Resources` و`Delay Type` و`Units` و`Allocation` و`Expression` تلخص طريقة حجز الموظف وزمن الخدمة. قيمة `1 rows` في `Resources` تعني وجود تعريف مورد واحد داخل نافذة العملية، وهو مجموعة `Support Agents`؛ لا تعني وجود موظف واحد في المركز. النص الكامل لتعبير زمن الخدمة موجود في الخطوة 4 أعلاه لأن عرض الخلية قد يقتطع نهايته.

<div align="center"><img src="images/call-center/05-process-spreadsheet.jpg" width="96%" alt="Spreadsheet View لصف Technical Support وأعمدة Action وResources وDelay Type وExpression"/></div>

أثناء `Run Mode` يظهر شريط `Command` في أسفل النافذة بدل جدول التحرير. بعد الضغط على `End` يعود `Spreadsheet View`. أما النتائج العددية فتظهر في تقرير Arena بعد انتهاء التشغيل.

---

<a id="arena-use-14"></a>
## 13. ▶️ التشغيل والنتائج الفعلية

### ⚙️ إعداد التشغيل

1. افتح `Run → Setup` وحدد `Base Time Units = Minutes` و`Number of Replications = 1` و`Warm-up Period = 0`.
2. اجعل `Replication Length = Infinite`، وأدخل شرط الانتهاء `Calls Completed.NumberOut >= 100`. بهذا ينتهي التشغيل بعد اكتمال خدمة المكالمات المئة، مهما بلغ زمنها.
3. فعّل جمع إحصاءات `Entities` و`Queues` و`Resources` و`Processes`.
4. نفّذ `Run → Check Model`، ثم `Run → Go` أو `Fast Forward`. في التشغيل الموثق، اجتاز النموذج الفحص دون أخطاء أو تحذيرات.

<div align="center"><img src="images/call-center/07-run-setup.png" width="90%" alt="إعداد Run Setup الفعلي: تكرار واحد، شرط انتهاء 100 مكالمة، ووحدة الزمن بالدقائق"/></div>

### 📊 قراءة التقرير

بعد انتهاء التشغيل، افتح تقرير Arena. يعرض `Wait Time` متوسط انتظار المكالمة قبل الخدمة، و`VA Time` متوسط زمن الخدمة، و`Total Time` متوسط الزمن من الوصول حتى المغادرة. صورة التقرير التالية تعرض هذه المقاييس للتشغيل الموثق:

<div align="center"><img src="images/call-center/03-results.jpg" width="96%" alt="تقرير Arena الفعلي: متوسط الانتظار 0.18 دقيقة، والخدمة 3.52، والزمن في النظام 3.70"/></div>

| المقياس | نتيجة تشغيل واحد |
|---|---:|
| المكالمات التي وصلت واكتملت | 100 و100 |
| زمن انتهاء المحاكاة | 252 دقيقة |
| متوسط الانتظار | 0.18 دقيقة |
| متوسط الخدمة | 3.52 دقيقة |
| متوسط الزمن في النظام | 3.70 دقيقة |
| أقصى انتظار | دقيقتان |
| متوسط طول الطابور | 0.07143 مكالمة |
| Aly: عدد المكالمات ونسبة الانشغال | 58 و75.00% |
| Bander: عدد المكالمات ونسبة الانشغال | 42 و64.68% |

تتحقق المجاميع: `58 + 42 = 100`، ومجموع أزمنة الانتظار `18` دقيقة، لذا `18 ÷ 100 = 0.18` دقيقة. ومجموع أزمنة الخدمة `352` دقيقة، لذا `(352 + 18) ÷ 100 = 3.70` دقائق في النظام.

هذه القيم ناتجة عن تكرار عشوائي واحد في Arena 17. يعرض التقرير `Insufficient` لفاصل الثقة، لذلك لا نستخلص منه تقديرًا إحصائيًا دقيقًا أو تفوقًا على سياسة إسناد أخرى. قد تختلف الأرقام عند إعادة التشغيل. كما أن جدول الشريحة 34 يستخدم تسلسلًا عشوائيًا لم يُقدَّم للنموذج، فلا يُتوقع تطابق نتائجه العددية مع هذا التشغيل.

### 🎬 فيديو تشغيل النموذج

[▶ مشاهدة تسجيل تشغيل Arena والانتقال إلى التقرير (15 ثانية)](https://github.com/talalalsultan246-cell/Arena-Simulation-Arabic-Guide/blob/main/guides/Arena/videos/Arena_Call_Center_Run_Slow.mp4)

إذا لم يعرض GitHub الفيديو في الصفحة، اضغط `View raw` لتشغيل الملف مباشرة.

يعرض المقطع المرفق جزءًا من تشغيل نموذج Call Center والانتقال إلى التقرير. الملف الأصلي مدته 10 ثوانٍ، وأبطأنا عرضه إلى نحو 15 ثانية لتسهيل المتابعة؛ ولا يعرض تسجيلًا كاملًا مدته ثلاث دقائق.

---


<a id="arena-use-ch3-outputs"></a>
## 13.1. فهم المخرجات الإحصائية ومقارنة السيناريوهات — Chapter 3

بعد Go وانتهاء المحاكاة، افتح Reports عند طلب Arena. قد يعرض البرنامج ملف Excel؛ احفظ نسخة مستقلة باسم السيناريو وأغلق التقرير قبل التشغيل التالي حتى لا تتداخل النتائج.

| نوع الإحصاء | ماذا يقيس؟ | أمثلة |
|---|---|---|
| **Tally (Observation-based)** | متوسط أو حد أقصى لقيم تُسجل عند حدوث أحداث معينة | زمن الانتظار لكل طلب، الوقت الكلي في النظام للطلبات المكتملة |
| **Time-persistent** | متوسط موزون بالوقت لحالة تتغير أثناء المحاكاة | طول الطابور، Work in Process (WIP)، انشغال المورد |
| **Counter** | عدد مرات وقوع حدث | عدد الطلبات الواصلة أو المنجزة |

متوسط الانتظار لا يساوي متوسط طول الطابور؛ الأول يقاس بالزمن والثاني بعدد الكيانات. نسبة الانشغال Utilization تقارن وقت إشغال المورد بإتاحته وفق تعريف التقرير. في حالة مورد واحد بسعة ثابتة، إذا عمل 360 دقيقة خلال فترة مقدارها 480 دقيقة فإن نسبة الانشغال = 75%.

### دراسة حالة الفصل الثالث: Serial vs. Parallel Processing

يناقش المرجع نظام إنجاز طلبات التمويل عبر أربع مهام متعاقبة وأربعة موظفين. المقارنة بين تخصص كل موظف في مهمة واحدة (Serial) وقدرة أي موظف على إنهاء كامل الطلب (Parallel).

**تصور المنطق:**

```mermaid
flowchart LR
    A[وصول الطلب] --> B[المهمة 1]
    B --> C[المهمة 2]
    C --> D[المهمة 3]
    D --> E[المهمة 4]
    E --> F[مغادرة]
```

```mermaid
flowchart LR
    A[وصول الطلب] --> Q[طابور مشترك]
    Q --> P[Process: مورد بسعة 4]
    P --> F[مغادرة]
```

في التصميم المتسلسل نستخدم أربع وحدات Process، لكل منها مورد بسعة 1. في المتوازي نستخدم Process واحداً ومورداً بسعة 4، مع Quantity = 1 لكل طلب؛ ويجمع زمن الخدمة أزمنة المهام الأربع. في نموذج الكتاب تتغير النتيجة عند الانتقال من زمن خدمة عشوائي إلى زمن ثابت. يوضح ذلك أثر تباين الخدمة وتجميع الموارد، وليس قاعدة تقول إن كل نظام متوازٍ أفضل.

### تمرين إضافي مستقل للطالب

بناءً على الفكرة السابقة، قارن في مكتب خدمات افتراضي أربعة موظفين متخصصين بأربعة موظفين متعددي المهارات. افترض أربع خطوات خدمة، بمتوسط 6 دقائق لكل خطوة، ووصول الطلبات كل 8 دقائق في المتوسط (EXPO(8)). اجعل السيناريوهات:

| السيناريو | الهيكل | زمن الخطوة |
|---|---|---|
| S1 | متسلسل، أربعة موارد مستقلة | EXPO(6) |
| S2 | متوازٍ، مورد واحد Capacity = 4 | EXPO(6)+EXPO(6)+EXPO(6)+EXPO(6) لكل طلب |
| S3 | متسلسل، أربعة موارد مستقلة | Constant = 6 |
| S4 | متوازٍ، مورد واحد Capacity = 4 | Constant = 24 لكل طلب |

شغّل كل سيناريو لمدة 480 دقيقة بنفس سياسة الوصول وحالة البداية وشروط التحليل، ثم كرر التجارب باستخدام إعداد عشوائي مناسب ومقارنة إحصائية لفروق المتوسطات. سجل النتائج الفعلية في الجدول التالي:

| السيناريو | Average Wait (min) | Average Total Time (min) | Average WIP | Number Completed | Utilization |
|---|---:|---:|---:|---:|---:|
| S1 | — | — | — | — | — |
| S2 | — | — | — | — | — |
| S3 | — | — | — | — | — |
| S4 | — | — | — | — | — |

عند قياس Utilization في S1 راجع انشغال كل موظف على حدة؛ وإذا حسبت متوسطاً فاذكر طريقة احتسابه. لا تستنتج تفوق سيناريو من تكرار واحد. قيّم فواصل الثقة للفروق، والأهمية العملية للتحسين، وأثر تدريب الموظفين والقيود الواقعية. هذه الأرقام المدخلة افتراضية لغرض التدريب، ولم يتم تشغيل التمرين أو توليد نتائج له أثناء إعداد هذا التحديث.

### قائمة تحقق قبل تسليم مشروع SDE 525

- [ ] النموذج يحاكي منطق النظام وحدوده، وليس الرسم فقط.
- [ ] التوزيعات ووحدات الزمن والسعات موثقة.
- [ ] جميع الوصلات وأسماء الموارد والطوابير صحيحة.
- [ ] شرط التوقف وطول التكرار وعدد التكرارات محددة بما يلائم هدف الدراسة.
- [ ] محفوظة ملفات DOE وتقارير كل سيناريو.
- [ ] تمت مراجعة النتائج والتحقق من منطقها، مع التمييز بين التحقق من صحة التنفيذ (Verification) وصلاحية تمثيل الواقع (Validation).
- [ ] المقارنات تذكر حدود النتائج العشوائية ولا تدعي دلالة إحصائية بلا اختبار.

---

<a id="arena-use-shortcuts"></a>
## 14. الأوامر السريعة

| الأمر | الوظيفة |
|---|---|
| File → New | نموذج جديد |
| Ctrl + S | حفظ النموذج |
| Ctrl + D | تكرار العنصر المحدد في Flowchart View |
| Esc | إيقاف مؤقت أثناء التشغيل بحسب وضع العرض |
| Home → Connect | توصيل الوحدات |
| Run → Check Model | فحص النموذج |
| Run → Setup | إعداد تشغيل المحاكاة |
| Run → Go | بدء المحاكاة |
| Reports | قراءة نتائج التشغيل |

---

<a id="arena-use-15"></a>
## 15. مصادر البرنامج

- Kelton, W. D., Zupick, N. B., & Ivey, N. J. (2024). *Simulation with Arena* (7th ed.). McGraw Hill. [صفحة الناشر الرسمية](https://www.mheducation.com/highered/product/simulation-with-arena-kelton.html). الفصل الثالث: A Guided Tour Through Arena. استُفيد أيضاً من عرض الفصل المرفق (62 شريحة) دون نشر العرض الأصلي أو صوره.
- [Rockwell Automation — Arena Training Course Agenda](https://www.rockwellautomation.com/en-au/products/software/arena-simulation/support/training/course-agenda.html)
- [Rockwell Automation — Discrete Event Modeling](https://www.rockwellautomation.com/en-se/products/software/arena-simulation/discrete-event-modeling.html)


- [Rockwell Automation — تنزيل Arena](https://www.rockwellautomation.com/en-us/products/software/arena-simulation/buying-options/download.html)
- [Rockwell Automation — Arena Basic Edition User's Guide، إعداد Resource Set](https://www.manualsdir.com/manuals/580146/rockwell-automation-arena-basic-edition-users-guide.html?page=39)
- [Getting Started with Arena — وصف Seize وRelease وSelection Rule](https://studylib.net/doc/28102816/getting-started-with-arena)

---

### إعداد الدليل

**Talal bin Ibrahim Alsultan**  
*Applied Information System • Data Science • Decision Sciences*  
King Saud University

[GitHub Profile](https://github.com/talalalsultan246-cell)

</div>
