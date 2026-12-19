# المنتقيات

للحصول على لون أو تاريخ أو وقت أو مدة أو رقم أو عنصر من قائمة أو ملف من المستخدم، لا تحتاج إلى تصميم نافذة من الصفر. توفر Tutisella! منتقيات جاهزة لجميع هذه الخيارات، وتُفتح عبر استدعاء دالة واحدة فقط.

كل منتقٍ يُرجع `Future`. عندما يؤكد المستخدم الاختيار تصل القيمة المختارة، وإذا تراجع أو أغلق النافذة يُرجع `null`.

## 1. قائمة المنتقيات

| الفئة | الدالة | النوع المُرجع |
|---|---|---|
| لون | `showColorPicker` | `Color?` |
| تاريخ | `showDatePicker` | `DateTime?` |
| نطاق تاريخ | `showDateRangePicker` | `DateTimeRange?` |
| تاريخ ووقت | `showDateTimePicker` | `DateTime?` |
| وقت | `showTimePicker` | `TimeOfDay?` |
| مدة | `showDurationPicker` | `Duration?` |
| رقم | `showNumberPicker` | `num?` |
| عنصر واحد | `showItemPicker<T>` | `T?` |
| عدة عناصر | `showMultiItemPicker<T>` | `List<T>?` |
| ملف واحد | `showFilePicker` | `PickedFile?` |
| عدة ملفات | `showFilesPicker` | `List<PickedFile>?` |
| صورة | `showImagePicker` | `PickedFile?` |

> تُنتظر جميع المنتقيات باستخدام `await`. لذلك يجب استدعاؤها داخل دالة حدث `async`.

## 2. منتقي الألوان

يتيح `showColorPicker` للمستخدم اختيار لون من لوحة الألوان أو من قنوات الألوان.

```dart
.button(
  text: 'اختر لونًا',
  onClick: (details) async {
    final color = await showColorPicker(
      initialColor: Colors.turquoise,
      enableAlpha: true,
    );
    if (color != null) {
      State('preview').setDecoration(
        Decoration(backgroundColor: color),
      );
    }
  },
)
```

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `initialColor` | `null` | اللون الابتدائي. |
| `enableAlpha` | `true` | يعرض إعداد الشفافية (ألفا). |

## 3. منتقيات التاريخ ونطاق التاريخ والوقت

### منتقي التاريخ

المعاملان `firstDate` و`lastDate` إلزاميان، ويحددان نطاق التواريخ القابل للاختيار.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

لتعطيل أيام معينة يمكنك استخدام `selectableDayPredicate`. على سبيل المثال، لتعطيل عطلات نهاية الأسبوع:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### منتقي نطاق التاريخ

لاختيار نطاق بين تاريخين يُستخدم `showDateRangePicker`. القيمة المُرجعة من نوع `DateTimeRange`.

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('إجمالي الأيام: ${range.duration.inDays}');
}
```

### منتقي التاريخ والوقت

للحصول على اليوم والوقت معًا في نافذة واحدة يُستخدم `showDateTimePicker`.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### منتقي الوقت

للحصول على الساعة والدقيقة فقط يُستخدم `showTimePicker`. القيمة المُرجعة من نوع `TimeOfDay`.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

باستخدام `TimeOfDay` يمكنك الوصول إلى الساعة (`hour`)، والدقيقة (`minute`)، وإجمالي الدقائق (`totalMinutes`)، والنص المنسق (`format(use24HourFormat: true)`). كما يعطي `TimeOfDay.now()` الوقت الحالي.

## 4. منتقيات المدة والرقم والقائمة

### منتقي المدة

للحصول على مدة بالساعات أو الدقائق أو الثواني يُستخدم `showDurationPicker`.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### منتقي الأرقام

لاختيار رقم ضمن نطاق محدد وبخطوة معينة يُستخدم `showNumberPicker`.

```dart
final count = await showNumberPicker(
  title: 'اختر العدد',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### منتقيات العنصر الواحد والعناصر المتعددة

لاختيار عنصر واحد من أي قائمة يُستخدم `showItemPicker`، ولاختيار أكثر من عنصر يُستخدم `showMultiItemPicker`.

```dart
final city = await showItemPicker<String>(
  title: 'اختر المدينة',
  items: ['إسطنبول', 'أنقرة', 'إزمير', 'بورصة'],
  initialValue: 'إسطنبول',
  searchable: true,
);
```

إذا كنت تستخدم أصنافك الخاصة في القائمة، يمكنك تحديد كيفية ظهورها على الشاشة عبر `labelBuilder`.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'الوسوم',
  items: ['Dart', 'الويب', 'الخادم', 'الألعاب'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

عند تمرير `searchable: true` يظهر مربع بحث أعلى القائمة.

## 5. منتقيات الملفات والصور

تتوفر ثلاث دوال لاختيار الملفات من المتصفح. تُرجع هذه الدوال الملف المختار ككائنات `PickedFile` قابلة للقراءة مباشرة في الذاكرة.

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} بايت)');
}
```

لاختيار عدة ملفات يُستخدم `showFilesPicker`.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

ولقبول ملفات الصور فقط يتوفر `showImagePicker`.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### خصائص PickedFile

| العضو | النوع | الوصف |
|---|---|---|
| `name` | `String` | اسم الملف. |
| `mimeType` | `String` | نوع الملف كما يبلغ عنه المتصفح. |
| `size` | `int` | حجم الملف بالبايت. |
| `extension` | `String` | امتداد الملف (بأحرف صغيرة). |
| `readBytes()` | `Future<Uint8List>` | يقرأ محتوى الملف كمصفوفة بايتات. |

> تقرأ الدوال `showFilePicker` و`showFilesPicker` و`showImagePicker` الملف من جهاز المستخدم فقط. للرفع إلى الخادم استخدم الدالة `pickFile` في قسم [رفع الملفات](/docs/file-upload).

إذا لم يكن امتداد الملف ضمن القائمة المسموح بها، أو تجاوز حجمه الحد `maxFileSize`، أو تم اختيار عدد ملفات يتجاوز `maxFiles`، فسيُكتب سجل تحذير وتُرجع النتيجة `null`.

## 6. التخصيص: السمة والنصوص والإعدادات

تقبل جميع المنتقيات، باستثناء منتقيات الملفات، المعاملات `dismissible` و`theme` و`texts` و`settings`.

### إعداد مخصص لاستدعاء واحد

```dart
final date = await showDatePicker(
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  dismissible: false,
  theme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 16,
  ),
  texts: PickerTexts(
    title: 'تاريخ الميلاد',
    cancel: 'إلغاء',
    confirm: 'اختيار',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### تطبيق الإعدادات على الصفحة بأكملها عبر السمة

بدلًا من إعادة كتابة إعدادات المظهر واللغة نفسها في كل منتقٍ، يمكنك وضعها داخل `TutisellaTheme`.

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: 'إلغاء',
    confirm: 'موافق',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    dateFormat: .dayMonthYear,
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| الصنف | ما وظيفته؟ |
|---|---|
| `PickerTheme` | الألوان، ونوع الخط، والأحجام، واستدارة الزوايا، وقواعد `styles` الإضافية. |
| `PickerTexts` | ترجمات `title` و`cancel` و`confirm` و`months` و`weekdays` و`messages`. |
| `PickerSettings` | `language` و`dateFormat` و`mondayFirst` و`use24HourFormat` و`dismissible`. |

إذا كان إعداد `language` يبدأ بـ `'tr'` (أو كانت لغة HTML للصفحة هي التركية)، فسيُختار يوم الإثنين افتراضيًا كأول أيام الأسبوع.

## 7. الخادم والعميل

تعمل المنتقيات في المتصفح فقط. عند استدعائها على الخادم، تكتب سجل تحذير وتُرجع `null`.

لذلك استخدم المنتقيات فقط داخل دوال الأحداث أو ضمن دورة حياة العميل.

## 8. الأخطاء الشائعة

**اخترت ملفًا لكن `showFilePicker` أرجعت `null`.**
قد لا يكون الملف المختار ضمن قائمة `allowedExtensions` أو قد يكون تجاوز الحد `maxFileSize`. كما تُرجع `null` أيضًا عندما يلغي المستخدم النافذة.

**لا تظهر العناصر بشكل صحيح في قائمة الأصناف المخصصة لدي.**
مرر `labelBuilder` داخل `showItemPicker` أو `showMultiItemPicker` لتحديد النص الذي سيُعرض من كل عنصر.

**أريد ألا يُغلق المنتقي عندما ينقر المستخدم خارجه.**
مرر `dismissible: false`. وبهذا لن يتمكن المستخدم من الخروج إلا عبر زري الإلغاء أو التأكيد.

**يُفتح منتقي الوقت بنظام 12 ساعة.**
مرر `use24HourFormat: true` أو حدده للتطبيق بأكمله عبر `PickerSettings`.

## الملخص

| الحاجة | استخدم |
|---|---|
| اختيار لون | `showColorPicker` |
| اختيار تاريخ أو نطاق | `showDatePicker`, `showDateRangePicker` |
| اختيار تاريخ ووقت | `showDateTimePicker`, `showTimePicker` |
| اختيار مدة أو رقم | `showDurationPicker`, `showNumberPicker` |
| الاختيار من قائمة | `showItemPicker`, `showMultiItemPicker` |
| قراءة ملف أو صورة من الجهاز | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| تنسيق جميع المنتقيات بشكل موحد | `pickerTheme` و`pickerTexts` و`pickerSettings` داخل `TutisellaTheme` |