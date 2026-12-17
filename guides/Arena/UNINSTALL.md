<div align="right" dir="rtl">

> **المسار الأساسي:** [الأدلة الرئيسية](../../README.md) | [دليل تثبيت Arena](./README.md) | [دليل استخدام Arena](./USAGE.md)

# **إزالة برنامج Arena Simulation بالكامل من Windows**

**إعداد:** Talal bin Ibrahim Alsultan  
**آخر تحديث:** 17 ديسمبر 2026

> دليل عملي لطلاب الجامعة لإلغاء تثبيت Arena 17 (بما في ذلك النسخة الطلابية)، وفحص الملفات المتبقية والاختصارات وإعدادات البرنامج والمكونات المصاحبة، ثم التأكد من نجاح الإزالة. ينطبق ترتيب الخطوات على Windows 10 وWindows 11، مع اختلاف بعض الأسماء والمسارات بين الإصدارات.

**مهم:** المقصود بالإزالة الكاملة هنا إزالة Arena نفسه وملفاته ومكوناته الحصرية التي لا تحتاجها. لا تُحذف مشاريع الطالب، أو ملفات الترخيص، أو مكتبات النظام المشتركة تلقائيًا. لا توجد قائمة واحدة مضمونة بكل ملفات كل إصدار وعلى جميع الأجهزة.

## المحتويات

1. [قبل البدء وحفظ مشاريعك](#1-قبل-البدء-وحفظ-مشاريعك)
2. [فحص البرامج المثبتة](#2-فحص-البرامج-المثبتة)
3. [إغلاق Arena والتحقق من الترخيص](#3-إغلاق-arena-والتحقق-من-الترخيص)
4. [إلغاء تثبيت Arena رسميًا](#4-إلغاء-تثبيت-arena-رسميًا)
5. [إزالة المكونات المصاحبة](#5-إزالة-المكونات-المصاحبة)
6. [إعادة تشغيل الجهاز](#6-إعادة-تشغيل-الجهاز)
7. [فحص المجلدات وبقايا التثبيت](#7-فحص-المجلدات-وبقايا-التثبيت)
8. [تنظيف الاختصارات وإعدادات المستخدم](#8-تنظيف-الاختصارات-وإعدادات-المستخدم)
9. [فحص سجل Windows والخدمات](#9-فحص-سجل-windows-والخدمات)
10. [التحقق النهائي](#10-التحقق-النهائي)
11. [معالجة المشكلات الشائعة](#11-معالجة-المشكلات-الشائعة)
12. [المراجع الرسمية](#12-المراجع-الرسمية)

## ترتيب الإزالة

حفظ المشاريع ← فحص البرامج والترخيص ← إلغاء تثبيت Arena ← مراجعة المكونات الإضافية ← إعادة التشغيل ← فحص البقايا وإزالتها بعد التحقق ← الفحص النهائي.

## 1. قبل البدء وحفظ مشاريعك

- احفظ جميع نماذجك ومجلدات المشروع في مجلد مستقل خارج مجلد تثبيت Arena، ويفضل نسخها إلى قرص خارجي أو مساحة تخزين موثوقة.
- احفظ ملفات النماذج مثل <code>.doe</code> و <code>.p</code> وملفات النتائج مثل <code>.out</code>، وكذلك Excel وقواعد البيانات والقوالب المخصصة والملفات المرتبطة بالنموذج.
- افتح النسخة الاحتياطية من مستكشف الملفات وتأكد من وجود ملفاتك، وليس مجرد اختصار لها.
- جهّز صلاحيات المسؤول لإنهاء الإزالة عند طلب Windows. على أجهزة الجامعة أو العمل، راجع قسم تقنية المعلومات قبل إزالة مكونات مشتركة.
- إن أمكن، أنشئ نقطة استعادة للنظام: Start → Create a restore point → System Protection → Create. نقطة الاستعادة ليست بديلًا عن نسخ المشاريع.
- إذا كنت تستخدم ترخيصًا مدفوعًا أو جامعيًا، لا تحذف ملفات التفعيل يدويًا. راجع الخطوة الثالثة.

**الأوامر في الدليل مخصصة للفحص في معظمها.** افتح PowerShell من Start، ويفضل نسخة Windows PowerShell 64-bit على النظام 64-bit. شغّل أوامر CMD فقط في Command Prompt. جميع النتائج المعروضة أدناه أمثلة توضيحية وليست تقارير من جهاز فعلي.

</div>

---

<div align="right" dir="rtl">

## 2. فحص البرامج المثبتة

### الأمر الأول: فتح قائمة البرامج للفحص البصري (CMD أو Run)

</div>

~~~cmd
appwiz.cpl
~~~

<div align="right" dir="rtl">

**النتيجة الفعلية المتوقعة:** يفتح الأمر نافذة رسومية بعنوان **Programs and Features** في لوحة التحكم (Control Panel)، وتظهر فيها عبارة **Uninstall or change a program** وقائمة البرامج المثبتة على الجهاز.

وجود عبارة Uninstall في عنوان الصفحة طبيعي؛ لا يبدأ الأمر بإزالة أي برنامج. لا يطبع الأمر قائمة نصية داخل CMD، ويمكن إغلاق النافذة دون أي تغيير.

للفحص البصري، اكتب Arena في مربع البحث أعلى النافذة، ثم تحقق من الاسم والإصدار والناشر. في هذه المرحلة لا تضغط Uninstall.

### بديل: فحص البرامج وعرض النتائج النصية داخل CMD

إذا كنت تريد ظهور أسماء Arena والمكونات المرتبطة مباشرة في نافذة الأوامر، انسخ السطر التالي كاملًا في CMD:

</div>

~~~cmd
powershell -NoProfile -Command "Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match 'Arena|FactoryTalk|Rockwell|CodeMeter' } | Select-Object DisplayName,DisplayVersion,Publisher | Format-Table -AutoSize"
~~~

<div align="right" dir="rtl">

**مثال توضيحي لشكل الإخراج النصي (قد تختلف الأسماء والإصدارات حسب الجهاز):**

</div>

~~~text
DisplayName                       DisplayVersion  Publisher
-----------                       --------------  ---------
Arena 17.00.01 (64 Bit)             17.00.01        Rockwell Automation, Inc.
FactoryTalk Activation Manager     5.02.00         Rockwell Automation, Inc.
FactoryTalk Diagnostics            6.50.00         Rockwell Automation, Inc.
FactoryTalk Updater Agent          4.20.01         Rockwell Automation, Inc.
CodeMeter Runtime Kit              8.20a           WIBU-SYSTEMS AG
~~~

<div align="right" dir="rtl">

هذا الأمر للفحص فقط. لا يحذف أي برنامج، ولا يعني ظهور أحد المكونات أنه خاص بـ Arena وحده. إذا كنت تستخدم PowerShell مباشرة، انتقل إلى الأمر الثاني التالي.

### الأمر الثاني: جرد Arena والمكونات المرتبطة (PowerShell)

</div>

~~~powershell
$keys = @(
  'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKCU:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)
Get-ItemProperty -Path $keys -ErrorAction SilentlyContinue |
  Where-Object {
    $_.DisplayName -match 'Arena|FactoryTalk|Rockwell|Crystal Reports|SQL Server Compact|Visual C\+\+|Sentinel|CodeMeter|FLEXnet'
  } |
  Select-Object DisplayName, DisplayVersion, Publisher, InstallLocation |
  Sort-Object DisplayName |
  Format-Table -AutoSize
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
DisplayName                    DisplayVersion  Publisher
-----------                    --------------  ---------
Arena                          17.00.01        Rockwell Automation
FactoryTalk Activation Manager  ...            Rockwell Automation
Microsoft Visual C++ ...        ...            Microsoft Corporation
~~~

<div align="right" dir="rtl">

هذا أمر قراءة فقط؛ ظهور اسم في القائمة لا يعني أنه ينبغي حذفه. سجّل مسار <code>InstallLocation</code> قبل إزالة Arena، فقد يكون على قرص آخر. قد يكون الحقل فارغًا في بعض المثبتات. لا تستخدم <code>Win32_Product</code> أو <code>wmic product</code> لهذا الجرد لأن الاستعلام قد يطلق عمليات تحقق وإصلاح لحزم MSI.

## 3. إغلاق Arena والتحقق من الترخيص

1. احفظ النماذج وأوقف المحاكاة الجارية وأغلق Arena، وأغلق Excel إذا كان مرتبطًا بالنموذج.
2. افتح Task Manager عبر Ctrl + Shift + Esc، ثم تأكد من إغلاق عمليات Arena الخاصة بك. لا تُنهِ عمليات النظام أو خدمات Rockwell المشتركة.
3. إن كنت تستخدم نسخة الطلاب دون تفعيل تجاري، لا تحاول تعديل ملفات الترخيص للتخلص من حالة الترخيص.
4. إذا كانت الرخصة محلية ومدفوعة وتريد نقلها لجهاز آخر، افتح FactoryTalk Activation Manager → Manage Activations → Rehost Activations، واتبع تعليمات Rockwell أو مسؤول الترخيص. لا تُعد استضافة ترخيص جامعي شبكي أو ترخيص لا تملكه دون موافقة المسؤول.

### الأمر الثالث: فحص عمليات Arena (PowerShell)

</div>

~~~powershell
Get-Process -ErrorAction SilentlyContinue |
  Where-Object { $_.ProcessName -match '^Arena($|[0-9_.-])' } |
  Select-Object ProcessName, Id, Path
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
ProcessName   Id     Path
-----------   --     ----
Arena         4321   C:\Program Files\Rockwell Software\Arena\Arena.exe
~~~

<div align="right" dir="rtl">

إذا لم يظهر صف، فلم يعثر هذا الفحص على عملية مطابقة. قد تختلف أسماء العمليات المساعدة؛ استخدم Task Manager وراجع موقع الملف قبل إنهاء أي عملية.

## 4. إلغاء تثبيت Arena رسميًا

هذه هي الطريقة الأساسية التي توصي بها Rockwell Automation.

**Windows 10 وWindows 11:**

1. اضغط Win + R.
2. اكتب <code>appwiz.cpl</code> ثم Enter.
3. ابحث عن برنامج Arena وتأكد من الاسم والناشر والإصدار.
4. اختر Uninstall أو Uninstall/Change.
5. إذا ظهرت نافذة المثبت، اختر Remove أو Uninstall وأكمل التعليمات. وافق على طلب UAC فقط إذا كان من المثبت الموثوق.
6. إذا وجدت أكثر من إصدار Arena وتريد إزالتها جميعًا، كرر الخطوة لكل إصدار ولكل مكوّن أو تحديث خاص بـ Arena يظهر مستقلاً.
7. إذا طلب المثبت إعادة التشغيل، أعد التشغيل قبل إكمال التنظيف.

**الطريقة البديلة في Windows 11:** Settings → Apps → Installed apps → Arena → ⋯ → Uninstall. في Windows 10: Settings → Apps → Apps & features.

| ما تراه | الإجراء |
| :--- | :--- |
| Arena | إزالة الإصدار المطلوب |
| Arena component / update مستقل | إزالة المكوّن بعد التحقق من ارتباطه حصريًا بـ Arena |
| Uninstall / Change | افتح المعالج واختر Remove |
| Repair فقط أو خطأ في الإزالة | لا تحذف الملفات بالقوة. راجع الخطوة 11 |

### الأمر الرابع: فحص بيانات إزالة Arena (PowerShell)

</div>

~~~powershell
Get-ItemProperty -Path $keys -ErrorAction SilentlyContinue |
  Where-Object { $_.DisplayName -match 'Arena' } |
  Format-List DisplayName, DisplayVersion, Publisher, InstallLocation, UninstallString
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
DisplayName     : Arena
DisplayVersion  : 17.00.01
Publisher       : Rockwell Automation
UninstallString : MsiExec.exe /I{PRODUCT-GUID}
~~~

<div align="right" dir="rtl">

نفّذ الأمر الثاني قبله في النافذة نفسها لتعريف <code>$keys</code>. الرمز PRODUCT-GUID في المثال ليس معرّفًا صالحًا. استخدم واجهة الإزالة أولًا، ولا تنفّذ سلسلة إزالة من سجل Windows على نحو آلي أو دون معرفة ما تشير إليه. إذا ثبت أن الحزمة MSI واحتجت إلى الإزالة من الطرفية، يمكن لمسؤول الجهاز استخدام <code>msiexec /x {GUID}</code> بعد التحقق من GUID الحقيقي للحزمة المطابقة؛ لا تخمّنه.

## 5. إزالة المكونات المصاحبة

بعد إزالة Arena، افتح Programs and Features مرة أخرى. لا تعتمد على تاريخ التثبيت وحده لإثبات أن المكوّن خاص بـ Arena.

| المكوّن | القرار |
| :--- | :--- |
| Arena وملحقاته الحصرية | أزلها بعد التحقق من الاسم والناشر |
| FactoryTalk Activation Manager | اختياري؛ أزله بالواجهة الرسمية فقط إذا لم تحتاجه أي برامج Rockwell أخرى وبعد تسوية الترخيص |
| FactoryTalk Services Platform أو أدوات Rockwell أخرى | لا تحذفها آليًا؛ أزل فقط ما ثبت أنه حصري للمقرر ولا تحتاجه البرامج الأخرى |
| Crystal Reports Runtime | قد يكون ضمن حزمة Arena؛ أزله فقط إن ثبت أنه لا يُستخدم في أي تطبيق آخر |
| SQL Server Compact 4.0 | قد يكون مثبتًا لأغراض أخرى. أبقه إذا لم تتحقق من عدم احتياج البرامج له |
| Microsoft Visual C++ Redistributable (x86 / x64) | أبقه؛ مكتبة تشغيل مشتركة قد تستخدمها برامج متعددة |
| .NET Framework / .NET Runtime | لا تزلها لمجرد إزالة Arena؛ قد تعتمد عليها Windows وتطبيقات أخرى |
| Microsoft Office / Excel | أبقه؛ ليس جزءًا حصريًا من Arena |
| Sentinel / CodeMeter / FLEXnet أو أدوات الترخيص | أبقها ما لم يؤكد مسؤول الترخيص أنها حصرية ويمكن إزالتها رسميًا |

**لا توجد طريقة عامة لتحديد اعتمادات كل التطبيقات المثبتة من الاسم فقط.** إذا لم تكن متأكدًا، اختر الإبقاء على المكوّن واستشر الدعم. لا تحتاج إلى إزالة المكتبات المشتركة لتعتبر Arena نفسه غير مثبت.

## 6. إعادة تشغيل الجهاز

احفظ أعمالك وأعد تشغيل Windows من قائمة Start → Power → Restart. بعد تسجيل الدخول، نفّذ الخطوات التالية. إعادة التشغيل تسمح بإكمال الإجراءات المؤجلة، لكنها لا تثبت وحدها نجاح الإزالة.

</div>

---

<div align="right" dir="rtl">

## 7. فحص المجلدات وبقايا التثبيت

### الأمر الخامس: البحث عن مجلدات Arena المحتملة (PowerShell)

</div>

~~~powershell
$roots = @(
  $env:ProgramFiles
  [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
  $env:ProgramData
  $env:LOCALAPPDATA
  $env:APPDATA
  [Environment]::GetFolderPath('CommonDocuments')
) | Where-Object { $_ } | Sort-Object -Unique

$paths = foreach ($root in $roots) {
  Join-Path $root 'Rockwell Software\Arena'
  Join-Path $root 'Rockwell Automation\Arena'
  Join-Path $root 'Arena'
}
$paths | Where-Object { Test-Path -LiteralPath $_ } |
  ForEach-Object { Get-Item -LiteralPath $_ -Force } |
  Select-Object FullName, LastWriteTime
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
FullName                                                    LastWriteTime
--------                                                    -------------
C:\Program Files\Rockwell Software\Arena                     ...
C:\Users\Public\Documents\Rockwell Software\Arena             ...
~~~

<div align="right" dir="rtl">

هذه مسارات مرشحة للفحص وليست قائمة رسمية شاملة لإصدار 17. قد توجد ملفات في مسار التثبيت المسجل سابقًا أو مجلد مخصص، وقد تكون المجلدات غير موجودة.

### الأمر السادس: مراجعة حزمة التنزيل المستخدمة في دليل التثبيت السابق

</div>

~~~powershell
$media = 'C:\RA\17.00.01.10_x64\17.00.01.10_x64\MediaImage'
if (Test-Path -LiteralPath $media) {
    Get-ChildItem -LiteralPath $media -Force |
        Select-Object Name, LastWriteTime
} else {
    'Installer media not found at the example path.'
}
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
Name
----
autorun.exe
Redist
...
~~~

<div align="right" dir="rtl">

هذا المسار مأخوذ من شرح التثبيت السابق فقط. راجع أيضًا Downloads والمجلد الذي فككت فيه حزمة Arena. لا تحذف <code>C:\RA</code> بالكامل، فقد يحتوي على ملفات أو برامج أخرى. بعد نجاح إلغاء التثبيت والتأكد من عدم احتياج الحزمة لإصلاحه، يمكن حذف مجلد التثبيت المنزّل أو ملف ZIP الخاص بـ Arena وحده.

### تنظيف المجلدات المتبقية يدويًا

1. افتح كل مجلد ظهر في أمر الفحص. تأكد أن محتوياته خاصة بـ Arena وأن البرنامج أُزيل دون أخطاء.
2. انسخ أي مشروع أو قالب أو نتائج موجودة فيه إلى مجلد النسخ الاحتياطية.
3. انقل المجلد الحصري المتبقي إلى سلة المحذوفات أو إلى مجلد احتياطي خارجي أولًا. افحص المجلد بدقة وتجنب الروابط الرمزية وملفات البرامج الأخرى.
4. بعد التأكد من عمل البرامج الأخرى وأنك لا تحتاج الملفات المنقولة، احذف النسخة المؤقتة إن رغبت.

**لا تحذف المجلدات الجذرية أو المشتركة** مثل Program Files أو ProgramData أو Rockwell Software أو Rockwell Automation أو Windows Installer أو Package Cache أو مجلدات التفعيل. لا تستخدم أوامر حذف شامل أو بحث وحذف بكلمة Arena على القرص كله.

## 8. تنظيف الاختصارات وإعدادات المستخدم

### الأمر السابع: فحص اختصارات قائمة Start وسطح المكتب (PowerShell)

</div>

~~~powershell
$places = @(
  [Environment]::GetFolderPath('DesktopDirectory')
  [Environment]::GetFolderPath('CommonDesktopDirectory')
  [Environment]::GetFolderPath('Programs')
  [Environment]::GetFolderPath('CommonPrograms')
) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } |
    Sort-Object -Unique

foreach ($place in $places) {
  Get-ChildItem -LiteralPath $place -Filter '*.lnk' -File -Recurse -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match 'Arena' } |
    Select-Object FullName
}
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
C:\Users\Public\Desktop\Arena.lnk
~~~

<div align="right" dir="rtl">

راجع Properties لكل اختصار وتأكد أن الهدف يعود إلى Arena الذي أزلته، ثم احذف الاختصار وحده. ألغِ تثبيته من شريط المهام أو Start إذا كان مثبتًا هناك.

### الأمر الثامن: فتح مجلد إعدادات المستخدم

</div>

~~~cmd
explorer "%APPDATA%"
~~~

<div align="right" dir="rtl">

أو نفّذ من CMD:

</div>

~~~cmd
explorer "%LOCALAPPDATA%"
~~~

<div align="right" dir="rtl">

**النتيجة المتوقعة:** تفتح نافذة File Explorer. استعرض فقط المجلدات الموجودة التي تخص Arena وحده. اتبع قواعد النسخ الاحتياطي والتنظيف في الخطوة 7. لا تحذف محتويات AppData كاملة، ولا تغيّر مجلدات مستخدمين آخرين دون إذن.

## 9. فحص سجل Windows والخدمات

### الأمر التاسع: فحص مفاتيح السجل المحتملة (PowerShell)

</div>

~~~powershell
$vendorKeys = @(
  'HKCU:\Software\Rockwell Software'
  'HKCU:\Software\Rockwell Automation'
  'HKLM:\SOFTWARE\Rockwell Software'
  'HKLM:\SOFTWARE\Rockwell Automation'
  'HKLM:\SOFTWARE\WOW6432Node\Rockwell Software'
  'HKLM:\SOFTWARE\WOW6432Node\Rockwell Automation'
)
foreach ($key in $vendorKeys) {
  if (Test-Path -LiteralPath $key) {
    Get-ChildItem -LiteralPath $key -ErrorAction SilentlyContinue |
      Where-Object { $_.PSChildName -match 'Arena' } |
      Select-Object Name
  }
}
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
HKEY_CURRENT_USER\Software\Rockwell Software\Arena
~~~

<div align="right" dir="rtl">

هذا فحص فقط للمفاتيح المباشرة في المسارات المحتملة؛ وجودها لا يعني أن البرنامج ما زال مثبتًا. لا تحذف مفاتيح الترخيص أو COM أو Windows Installer يدويًا. اترك المفاتيح غير الواضحة كما هي. إذا أكد الدعم أن مفتاح إعدادات Arena حصري ويمكن حذفه، افتح regedit، حدّد المفتاح الفرعي الدقيق، ثم File → Export مع Selected branch واحفظ ملف .reg قبل حذفه. لا تحذف مفتاح الناشر الأب أو مفاتيح السجل العامة.

### الأمر العاشر: فحص الخدمات المرتبطة (PowerShell)

</div>

~~~powershell
Get-CimInstance Win32_Service |
  Where-Object {
    $_.DisplayName -match 'Arena|FactoryTalk|Rockwell|FLEXnet|Sentinel|CodeMeter' -or
    $_.PathName -match 'Rockwell'
  } |
  Select-Object Name, DisplayName, State, PathName |
  Format-Table -AutoSize
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع (مثال):**

</div>

~~~text
Name                 DisplayName                State
----                 -----------                -----
[example]            FactoryTalk ...            Running
~~~

<div align="right" dir="rtl">

قد تبقى خدمات التفعيل أو الخدمات المشتركة إذا قررت الإبقاء على مكوناتها؛ وهذا لا يعني فشل إزالة Arena. لا توقف خدمة مشتركة ولا تستخدم <code>sc delete</code>؛ أزل الحزمة المالكة رسميًا فقط إذا كانت غير مطلوبة.

## 10. التحقق النهائي

### الأمر الحادي عشر: التحقق من قائمة البرامج بعد الإزالة (PowerShell)

</div>

~~~powershell
$keys = @(
  'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
  'HKCU:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)
$arena = @(Get-ItemProperty -Path $keys -ErrorAction SilentlyContinue |
  Where-Object { $_.DisplayName -match 'Arena' })
if ($arena.Count -eq 0) {
    'No matching Arena entries found in the checked uninstall keys.'
} else {
    $arena | Select-Object DisplayName, DisplayVersion, Publisher
}
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع عند عدم وجود تطابق:**

</div>

~~~text
No matching Arena entries found in the checked uninstall keys.
~~~

<div align="right" dir="rtl">

الرسالة تعني عدم العثور على تسجيل باسم مطابق ضمن المسارات المفحوصة، وليس إثباتًا لغياب كل أثر على القرص.

### الأمر الثاني عشر: فحص Arena.exe في مسارات PATH

</div>

~~~powershell
$exe = Get-Command Arena.exe -ErrorAction SilentlyContinue
if ($exe) { $exe.Source } else { 'Arena.exe not found on PATH.' }
~~~

<div align="right" dir="rtl">

**شكل النتيجة المتوقع:**

</div>

~~~text
Arena.exe not found on PATH.
~~~

<div align="right" dir="rtl">

عدم وجوده ضمن PATH لا يثبت عدم وجوده في مكان آخر. أعد فحص المسار الذي سجلته قبل الإزالة ومجلدات الخطوة 7.

### فحص شامل في ملف واحد (اختياري)

يمكن تنزيل ملف [Arena-Uninstall-Audit.ps1](./Arena-Uninstall-Audit.ps1) المفتوح المصدر من GitHub. يجمع عدة فحوص قراءة فقط. راجع محتواه أولًا؛ لا يقوم بإزالة أو تنزيل أو تعديل شيء ولا يحتاج تجاوز سياسة التشغيل.

بعد تنزيل الملف اختر مجلدًا معروفًا مثل Downloads، وافتح نافذة Windows PowerShell في المجلد نفسه، ثم نفّذ `.\Arena-Uninstall-Audit.ps1` (الفحص فقط). إذا كانت سياسة PowerShell تمنع تشغيل الملفات، لا تغيّر سياسة الجهاز. استخدم الأوامر المنفصلة أعلاه بدلًا من ذلك.

### قائمة التحقق

- [ ] مشاريع Arena وملفات النتائج محفوظة خارج مجلد البرنامج.
- [ ] Arena وإصداراته المطلوبة لم تعد تظهر في Programs and Features.
- [ ] لا توجد عملية Arena تعمل.
- [ ] تم فحص المجلدات المتبقية والاختصارات وتنظيف الحصري منها.
- [ ] تم الاحتفاظ بمكتبات النظام والمكونات التي تعتمد عليها تطبيقات أخرى.
- [ ] تم التعامل مع الرخصة وفق تعليمات المالك أو الجامعة.
- [ ] تم إعادة التشغيل وتكرار الفحوص.

**متى أعتبر الإزالة ناجحة؟** عندما يكتمل المعالج الرسمي وتختفي الإدخالات الخاصة بـ Arena المطلوب إزالته وتتأكد من عدم وجود ملفاته التنفيذية في مسارات تثبيته المعروفة، ثم تنظف البقايا الحصرية بعد النسخ الاحتياطي. يمكن الاحتفاظ بملفات المشروع والمكتبات المشتركة والتراخيص حسب الحاجة.

## 11. معالجة المشكلات الشائعة

| المشكلة | الحل |
| :--- | :--- |
| لا يظهر Arena في Settings | افتح appwiz.cpl وافحص سجل الإزالة بالأمر 2 |
| خيار Uninstall غير متاح أو تظهر رسالة خطأ | أعد التشغيل. استخدم إرشادات Microsoft لإصلاح مشكلات التثبيت والإزالة. إذا طلب المثبت ملفات مصدر، استعد الحزمة الرسمية المطابقة للإصدار أو تواصل مع Rockwell |
| الخطأ 1603 | فشل MSI؛ لا تحذف المفاتيح عشوائيًا. راجع سجل المعالج واستعن بالدعم |
| الخطأ 1618 | هناك تثبيت آخر قيد التنفيذ. انتظر اكتماله أو أعد التشغيل إذا لزم الأمر |
| الرمز 3010 | العملية نجحت لكن يلزم إعادة تشغيل الجهاز لإكمالها |
| الخطأ 1605 | المنتج غير معروف لـ MSI أو ليس مسجلًا كمنتج مثبت في ذلك السياق؛ تحقق من GUID ولا تفترض أن كل البقايا اختفت |
| Access denied أو الملف قيد الاستخدام | أغلق Arena وأعد التشغيل، وراجع صلاحيات المجلد؛ لا تستولِ على صلاحيات مجلدات النظام ولا تحذف الملفات المقفلة بالقوة |
| مشكلة تخص تفعيل Arena | راجع مسؤول الرخصة أو Rockwell؛ لا تحذف ملفات الترخيص بغرض إعادة ضبطه |
| الرغبة في تثبيت Arena من جديد | افتح [دليل التثبيت](./README.md) بعد اكتمال الإزالة والتحقق |

## 12. المراجع الرسمية

- [Rockwell Automation – Arena Simulation FAQs (Installation / Uninstall)](https://www.rockwellautomation.com/en-us/products/software/arena-simulation/support/frequently-asked-questions.html)
- [Rockwell Automation – FactoryTalk Activation Manager: Rehost Activations](https://activate.rockwellautomation.com/ActivationHelp/24360.htm)
- [Microsoft Support – Uninstall or remove apps and programs in Windows](https://support.microsoft.com/en-us/windows/apps/uninstall-or-remove-apps-and-programs-in-windows)
- [Microsoft Learn – Working with software installations (PowerShell)](https://learn.microsoft.com/en-us/powershell/scripting/samples/working-with-software-installations)
- [Microsoft Learn – Windows Installer uninstall registry key](https://learn.microsoft.com/en-us/windows/win32/msi/uninstall-registry-key)
- [Microsoft Learn – Windows Installer error codes](https://learn.microsoft.com/en-us/windows/desktop/Msi/error-codes)
- [Microsoft Support – System Restore](https://support.microsoft.com/en-us/windows/experience/backup-recovery/system-restore)
- [Microsoft Support – Back up and restore the registry](https://support.microsoft.com/en-us/windows/experience/backup-recovery/how-to-back-up-and-restore-the-registry-in-windows)

**حدود التحقق:** لم يتم تنفيذ الإزالة على جهاز Windows مثبت عليه Arena 17 أثناء إعداد هذا الدليل. خطوات الإزالة الأساسية مبنية على وثائق الشركة، أما المسارات والأوامر الإضافية فهي لفحص البقايا المحتملة وليست ضمانًا لإزالة جميع آثار كل نسخة.

---

**Talal bin Ibrahim Alsultan**  
نظم المعلومات التطبيقية • علم البيانات • علوم القرار  
King Saud University

</div>
