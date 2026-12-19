# السمة

في تطبيقات الويب، تُعد كتابة الألوان نفسها ونوع الخط نفسه بشكل منفصل لكل عنوان ولكل زر ولكل بطاقة أمراً متعباً ويزيد من صعوبة الصيانة. فعندما ترغب في تغيير لون ما، تضطر إلى تحديث عشرات الملفات.

تحل Tutisella! هذه المشكلة من خلال فئة `TutisellaTheme`. يمكنك إدارة خلفية الصفحة، واللون الأساسي، والخطوط، والوضع الداكن أو الفاتح، والمظهر المشترك لجميع الكتل الأساسية من مكان واحد.

## 1. إنشاء سمة وإسنادها إلى الصفحة

بأبسط صورة، يمكنك تعريف سمة وإسنادها إلى الصفحة عبر معامل `theme`.

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

بعد ذلك يمكنك استخدام هذه السمة في الصفحات التي تريدها.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('الصفحة الرئيسية'),
    .p('تُطبق ألوان السمة تلقائياً.'),
    .button(text: 'متابعة'),
  ],
)
```

يمكنك تعريف السمة في ملف مشترك أو داخل `app.dart` وإسنادها إلى جميع صفحاتك. وبهذه الطريقة ينعكس تغيير لون واحد على تطبيقك بأكمله.

## 2. معاملات الألوان

توفر `TutisellaTheme` ثمانية معاملات ألوان أساسية تشكّل نظام الألوان الخاص بالتطبيق.

| المعامل | النوع | الوصف |
|---|---|---|
| `background` | `Color?` | لون خلفية الصفحة. |
| `primary` | `Color?` | لون التمييز الأساسي. يُستخدم في الأزرار والروابط. |
| `onPrimary` | `Color?` | لون النص فوق لون التمييز الأساسي. |
| `surface` | `Color?` | لون خلفية البطاقات والنوافذ والإشعارات. |
| `secondSurface` | `Color?` | خلفية المساحات الثانوية وكتل الشيفرة والأسطر المميزة. |
| `textColor` | `Color?` | لون النص الأساسي. |
| `secondaryTextColor` | `Color?` | لون النص المساعد والنص التوضيحي (placeholder). |
| `borderColor` | `Color?` | لون الحدود وخطوط الفصل. |

تُضاف هذه القيم إلى الصفحة كمتغيرات CSS. وإذا لم تمرر أي قيمة، تستخدم Tutisella! قيماً افتراضية تتكيف مع كل من الوضع الفاتح والوضع الداكن.

| المعامل | متغير CSS المُنشأ |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

وإذا أردت، يمكنك استخدام هذه المتغيرات مباشرةً داخل `Decoration` مخصص.

## 3. الوضع الداكن والفاتح

يوجد في Tutisella! إعدادان يتحكمان في الوضع الفاتح والداكن: `colorScheme` داخل `TutisellaTheme` و`isDarkTheme` داخل `Page`.

### ColorScheme

يُعلم `colorScheme` المتصفح والألوان الافتراضية بنظام الألوان الذي ستعمل به الصفحة.

| القيمة | الوصف |
|---|---|
| `.dark` | يفرض الوضع الداكن. يكون مفعّلاً افتراضياً. |
| `.light` | يفرض الوضع الفاتح. |
| `.lightDark` | يتغير حسب تفضيل نظام التشغيل لدى المستخدم. |
| `.normal` | يستخدم السلوك الافتراضي للمتصفح. |
| `.onlyLight` | يطبق الوضع الفاتح فقط. |
| `.onlyDark` | يطبق الوضع الداكن فقط. |

### isDarkTheme

يأخذ معامل `isDarkTheme` في فئة `Page` القيمة `true` افتراضياً. وعند تحديد الصفحة كداكنة، تُضاف البيانات الوصفية الخاصة بالمتصفح وإضافات الوضع الداكن إلى قسم `head` في مستند HTML.

إذا كنت تنشئ سمة فاتحة، يجب عليك تحديث كل من `colorScheme` و`isDarkTheme` معاً.

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('السمة الفاتحة'),
    .p('تظهر الصفحة بنظام الألوان الفاتح.'),
  ],
)
```

للتوافق مع تفضيل نظام المستخدم، يمكنك تمرير `colorScheme: .lightDark`، والاستفادة من انتقالات الألوان الجاهزة بين الفاتح والداكن في Tutisella! دون الحاجة إلى تحديد ألوان.

## 4. الخطوط

تقدم Tutisella! افتراضياً خطوط `Geist Sans` و`Geist Mono` و`Poppins` من داخلها مباشرة، ولا يلزم أي عنوان خارجي لاستخدامها.

لتغيير الخط العام للصفحة، يمكنك استخدام معامل `fontFamily`.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

إذا أردت تحديد اسم خط مخصص، يمكنك استخدام `FontFamily.named`. ولتعريف عدة خطوط مع خطوط بديلة احتياطية، يوجد `FontFamily.fallbacks`.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

إذا كنت ستستخدم خطاً غير مثبّت في النظام، لا تنسَ تحميله إلى الصفحة عبر `imports`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('خط مخصص'),
  ],
)
```

لتحميل ملف خط محلي، يمكنك استخدام `Import.localFont('اسم الخط', 'fonts/font.woff2')`.

### قيم FontFamily الجاهزة

| القيمة | المقابل |
|---|---|
| `FontFamily.systemUi` | خط نظام التشغيل |
| `FontFamily.sansSerif` | خط عام بدون زوائد |
| `FontFamily.serif` | خط بزوائد |
| `FontFamily.monospace` | خط أحادي العرض |
| `FontFamily.uiSansSerif` | خط واجهة بدون زوائد |
| `FontFamily.uiSerif` | خط واجهة بزوائد |
| `FontFamily.uiMonospace` | خط واجهة أحادي العرض |
| `FontFamily.uiRounded` | خط واجهة بحواف دائرية |

## 5. تنسيق الكتل بشكل جماعي

بعيداً عن الألوان، يمكنك تخصيص مظهر جميع العناوين أو جميع الأزرار أو جميع حقول الإدخال واحداً تلو الآخر عبر `TutisellaTheme`.

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

تُطبق الأنماط التي تحددها هنا بمحددات ذات أولوية منخفضة. أي أنه عندما تمنح أي كتلة معامل `decoration` الخاص بها، فإن نمط الكتلة نفسها يتجاوز دائماً نمط السمة.

### الحقول القابلة للتخصيص

| الفئة | المعاملات |
|---|---|
| عام | `body`، `text` |
| النصوص | `h1`، `h2`، `h3`، `h4`، `h5`، `h6`، `paragraph` |
| الوسائط | `image`، `video`، `audio` |
| النماذج والتفاعل | `button`، `input`، `checkbox`، `radio`، `range`، `select`، `textarea`، `form`، `label` |
| الجداول | `table`، `tableHeader`، `tableRow`، `tableCell` |
| التنقل والقوائم | `link`، `navigation`، `list`، `listItem` |
| النوافذ والبطاقات | `dialog`، `modal`، `toast`، `popup`، `card` |

### قواعد CSS المخصصة (cssRules)

حيثما لا تكفي الحقول الجاهزة، يمكنك استخدام خريطة `cssRules` لأسماء الفئات أو المحددات.

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### تعطيل الأنماط الافتراضية (useDefaults)

تحمّل Tutisella! في البداية حزمة أنماط أساسية حديثة وخطوطاً افتراضية لفئات `button` و`input` و`h1` و`p` والنوافذ. إذا أردت بناء بنية CSS الخاصة بك بالكامل من الصفر، يمكنك تمرير `useDefaults: false`.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

عندما تكون `useDefaults: false`، لا تُضاف الخطوط الافتراضية وأنماط المكونات الجاهزة إلى الصفحة. بل يُنشأ فقط ما قمت بتعريفه من متغيرات الألوان وأنماط المكونات و`cssRules`.

## 6. سمات المنتقيات ونصوصها

إذا كنت تستخدم منتقيات التاريخ أو الوقت أو اللون أو القيمة، يمكنك ربط مظهرها وإعدادات لغتها بالسمة أيضاً.

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'إلغاء',
    confirm: 'اختيار',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| المعامل | النوع | الوصف |
|---|---|---|
| `pickerTheme` | `PickerTheme` | يحدد ألوان المنتقيات وخطوطها ونصف قطر زواياها. |
| `pickerTexts` | `PickerTexts` | يخصص النصوص مثل الإلغاء والتأكيد وأسماء الأشهر والأيام. |
| `pickerSettings` | `PickerSettings` | يضبط اللغة ونظام 24 ساعة وأول يوم في الأسبوع وترتيب التاريخ. |

## 7. أخطاء شائعة

**أنشأت سمة فاتحة لكن حقول النماذج أو شريط التمرير بقيت داكنة.**
تأكد من تمرير كل من `isDarkTheme: false` داخل `Page` و`colorScheme: .light` داخل `TutisellaTheme` معاً.

**الخط المخصص لا يُحمَّل.**
يخبر `FontFamily.named` المتصفح فقط باسم الخط الذي يبحث عنه. إذا لم يكن الخط مدمجاً، لا تنسَ إضافته إلى الصفحة باستخدام `Import.googleFont(...)` أو `Import.localFont(...)`.

**غيّرت لون الزر في السمة لكن الزر لم يتغير.**
إذا كنت قد عرّفت `backgroundColor` في معامل `decoration` الخاص بالزر نفسه، فسيطغى ذلك اللون على نمط السمة. أزل الخلفية المخصصة من الكتلة ليسري النمط العام.

**أضطر إلى كتابة السمة مراراً وتكراراً في كل صفحة.**
عرّف كائن `TutisellaTheme` واحداً أو getter واحداً، ومرّر الكائن نفسه إلى معامل `theme` في جميع صفحاتك.

## الملخص

| الحاجة | استخدم |
|---|---|
| تحديد ألوان التطبيق | `background`، `primary`، `surface`، `textColor` |
| اختيار الوضع الداكن أو الفاتح | `colorScheme` و`Page.isDarkTheme` |
| تغيير نوع الخط | `fontFamily` و`Page.imports` عند الحاجة |
| تنسيق جميع العناوين أو الأزرار | حقول `Decoration` مثل `h1` و`button` و`input` |
| كتابة قواعد محددات مخصصة | `cssRules` |
| تعطيل الأنماط المدمجة | `useDefaults: false` |
| مواءمة المنتقيات مع السمة | `pickerTheme`، `pickerTexts`، `pickerSettings` |
