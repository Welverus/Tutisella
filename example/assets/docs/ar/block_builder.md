# بنية Block والكتل

عند إنشاء واجهة مستخدم داخل Tutisella!، فإن الفئة التي ستستخدمها بشكل متكرر هي فئة `Block`. بدءاً من العنوان البسيط وصولاً إلى بنية النماذج المعقدة، ومن الصورة إلى المكون المتحرك، يتم تمثيل جميع عناصر الواجهة من خلال هذه الفئة.

يقدم Tutisella!، إلى جانب 110 (أو أكثر!) من دوال المكونات الجاهزة، دعماً لـ Markdown وبنية Block عامة تتيح لك إنشاء عناصر HTML مخصصة.

في هذا القسم، سنستعرض المكونات الجاهزة، وكيفية استخدامها، والعمليات التي تمر بها في الخلفية.

## 1. بنية فئة Block

إن الطريقة الأساسية لإنشاء كائن Block هي استخدام الدالة البانية لفئة `Block` مباشرةً.

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('مرحباً بالعالم!'),
    .p('مرحباً بكم في تطبيقي على Tutisella.'),
  ],
)
```

في هذا المثال، أنشأنا عنصر HTML من نوع `div`، وحددنا مظهره، ووضعنا بداخله مكونين مختلفين.

### معاملات Block

| المعامل | النوع | الوصف |
|---|---|---|
| `tag` | `String` | يحدد وسم HTML الذي سيتم إنشاؤه. |
| `id` | `String` | يحدد معرّف المكون. |
| `text` | `String?` | يحدد المحتوى النصي للمكون. |
| `contents` | `List<Block>?` | يحتوي على المكونات الفرعية. |
| `decoration` | `Decoration?` | يعرّف خصائص CSS. |
| `attributes` | `Attributes?` | يعرّف سمات HTML والأحداث. |
| `className` | `String?` | يحدد فئات CSS. |
| `title` | `String?` | يوفر معلومات إضافية حول المكون. |
| `role` | `String?` | يحدد دور إمكانية الوصول للمكون. |
| `tabindex` | `String?` | ينظم سلوك التركيز عبر لوحة المفاتيح. |
| `lang` | `String?` | يحدد لغة المحتوى. |
| `dir` | `String?` | يحدد اتجاه كتابة النص. |
| `dataName` | `String?` | يضيف سمة `data-name` إلى عنصر HTML. |
| `onClick` | `EventCallback?` | يدير حدث النقر. |

المعامل الإلزامي الوحيد في الدالة البانية العامة لـ Block هو قيمة `tag`. أما المكونات الجاهزة فقد تحتوي على معاملات إلزامية مختلفة حسب الغرض من استخدامها.

[استعرض الشيفرة المصدرية | فئة Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. كيف تعمل كتل Block الجاهزة؟

يوفر Tutisella! دوال مساعدة متنوعة حتى لا تضطر إلى إنشاء كل عنصر HTML يدوياً.

على سبيل المثال، لنفترض أننا نريد إنشاء عنوان.

```dart
Block(
  tag: 'h1',
  text: 'مرحباً بالعالم!',
)
```

يمكننا إنشاء المكون نفسه بالتعبير التالي أيضاً.

```dart
Block.h1('مرحباً بالعالم!')
```

عند فحص الشيفرة المصدرية لفئة `Block`، نصادف التعريفات التالية.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

هنا يتم الاستفادة من ميزة لغة Dart في استخدام الدوال كقيم. إذ يشير `Block.h1` مباشرةً إلى الدالة `Text.h1`.

بالتالي، فإن الاستخدامات الثلاثة التالية متكافئة.

```dart
Block first = Block.h1('مرحباً!');
Block second = Text.h1('مرحباً!');
Block third = .h1('مرحباً!');
```

يستفيد الاستخدام الثالث من ميزة **dot shorthand** في Dart. وبما أن نوع البيانات المتوقع معروف، فلا يلزم إعادة كتابة اسم الفئة.

### دالة buildBlock

تستفيد العديد من المكونات الجاهزة مثل الأزرار، وعناصر النماذج، ومكونات الوسائط، والجداول من دالة مساعدة مشتركة في الخلفية تُسمى `buildBlock()`.

على سبيل المثال:

```dart
Block.button(
  text: 'حفظ',
  disabled: false,
  onClick: (details) {
    print('تم النقر على زر الحفظ.');
  },
)
```

يمر هذا الاستدعاء بالمراحل التالية.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── يجهز سمات HTML
      ├── يربط دوال الأحداث
      ├── ينقل الخصائص البصرية
      └── ينشئ كائن Block
```

ليس كل مكون مضطراً لاستخدام هذه الدالة المساعدة. فعلى سبيل المثال، تمتلك مكونات النصوص والتخطيط آليات إنشاء خاصة بها.

تُستخدم دالة `buildBlock()` في الآلية الداخلية لإطار العمل. عند تطوير التطبيقات، يكفيك استخدام فئة `Block` العامة والدوال الجاهزة.

- [تعريفات دوال Block](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [الشيفرة المصدرية لدالة buildBlock](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. مكونات النصوص

تُعرّف مكونات النصوص داخل فئة `Text`.

يتيح لك Tutisella! إنشاء عناصر نصية لأغراض مختلفة مع الحفاظ على البنية الدلالية لـ HTML.

| Block | الغرض من الاستخدام |
|---|---|
| `.h1()` – `.h6()` | عناوين بمستويات مختلفة |
| `.p()` | فقرة |
| `.span()` | مجموعة نصية مضمنة داخل السطر |
| `.b()` | نص يلفت الانتباه بصرياً |
| `.strong()` | محتوى مهم |
| `.i()` | تعبير أو مصطلح مختلف |
| `.em()` | توكيد دلالي |
| `.u()` | تمييز نصي |
| `.s()` | محتوى لم يعد محدّثاً |
| `.small()` | شروحات إضافية ونصوص صغيرة |
| `.mark()` | نص مظلّل ومميز |
| `.del()` | محتوى محذوف |
| `.ins()` | محتوى مضاف لاحقاً |
| `.sub()` | نص منخفض |
| `.sup()` | نص مرتفع |
| `.code()` | شيفرة مصدرية |
| `.pre()` | نص منسق مسبقاً |
| `.blockquote()` | اقتباس على مستوى الكتلة |
| `.q()` | اقتباس مضمن داخل السطر |
| `.cite()` | اسم عمل أو عنوان مصدر |
| `.abbr()` | اختصار |
| `.kbd()` | إدخال لوحة المفاتيح |
| `.samp()` | مثال على مخرجات برنامج |
| `.variable()` | متغير أو تعبير رياضي |
| `.dfn()` | مصطلح قيد التعريف |
| `.time()` | تاريخ أو وقت |
| `.address()` | معلومات الاتصال |
| `.label()` | تسمية |
| `.a()` | عنصر رابط HTML |
| `.br()` | فاصل سطر |
| `.wbr()` | نقطة محتملة لكسر السطر |
| `.rich()` | دمج عدة مكونات نصية |

على سبيل المثال:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('التثبيت'),
    .p('نفّذ الأمر التالي عبر الطرفية.'),
    .code('dart pub add tutisella'),
    .small('يتطلب توفر Dart SDK.'),
  ],
)
```

### النصوص الغنية

عندما تريد منح جزء محدد فقط من النص مظهراً أو معنى مختلفاً، يمكنك استخدام `.rich()`.

```dart
Block.rich(
  contents: [
    .span('هذا الإجراء '),
    .strong('لا يمكن التراجع عنه'),
    .span('. هل تريد المتابعة؟'),
  ],
)
```

### تلوين الشيفرة البرمجية

يمكنك تفعيل تلوين الشيفرات المصدرية حسب بنيتها النحوية باستخدام خاصية `highlightLanguage` داخل `Decoration`.

```dart
Block.pre(
  '''
void main() {
  print("مرحباً بالعالم!");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

تُدعم صيغ مثل Dart وJava وKotlin وJavaScript وTypeScript وPython وHTML وCSS وSQL وJSON وYAML وBash وPowerShell وC وC++ وCSV.

- [الشيفرة المصدرية لـ Text](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [آلية تلوين الشيفرة البرمجية](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. مكونات التخطيط

تحدد مكونات التخطيط كيفية تموضع كائنات Block الأخرى داخل الصفحة.

تُعرّف هذه المكونات داخل فئة `Layout` وتستفيد بشكل أساسي من خصائص CSS Flexbox وGrid.

| Block | الوصف |
|---|---|
| `.row()` | يرتب المكونات أفقياً. |
| `.column()` | يرتب المكونات عمودياً. |
| `.stack()` | يتيح وضع المكونات فوق بعضها البعض. |
| `.positioned()` | يحدد الموضع المطلق للمكون. |
| `.wrap()` | ينقل المكونات التي لا تتسع للمساحة إلى سطر جديد. |
| `.grid()` | ينشئ شبكة وفقاً لعدد الأعمدة المحدد. |
| `.center()` | يوسط المكون أفقياً وعمودياً. |
| `.spacer()` | ينشئ فراغاً مرناً. |
| `.sizedBox()` | ينشئ مساحة بأبعاد محددة. |

### Row و Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('ملف المستخدم'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'تعديل'),
      ],
    ),
  ],
)
```

المعاملات التي ستواجهها كثيراً داخل `Row` و`Column` هي التالية.

| المعامل | الوصف |
|---|---|
| `mainAlignment` | يحدد المحاذاة على المحور الرئيسي. |
| `crossAlignment` | يحدد المحاذاة على المحور المتقاطع. |
| `gap` | يحدد المسافة بين المكونات. |
| `scrollable` | يفعّل التمرير على المحور الرئيسي. |
| `isExpanded` | يجعل المكون يملأ المساحة المتاحة في التخطيط المرن. |

المحور الرئيسي لـ `Row` هو الأفقي، أما لـ `Column` فهو العمودي. ويؤثر هذا الوضع مباشرةً على سلوك معاملات المحاذاة.

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('الأول'),
    .p('الثاني'),
    .p('الثالث'),
    .p('الرابع'),
    .p('الخامس'),
    .p('السادس'),
  ],
)
```

ينشئ هذا المثال تخطيطاً من ثلاثة أعمدة.

```text
┌───────────┬───────────┬───────────┐
│ الأول     │ الثاني    │ الثالث    │
├───────────┼───────────┼───────────┤
│ الرابع    │ الخامس    │ السادس    │
└───────────┴───────────┴───────────┘
```

### Stack و Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('جديد'),
    ),
  ],
)
```

يضع `Stack` المكونات الفرعية في نفس منطقة CSS Grid. بينما يغيّر `Positioned` خصائص التموضع في CSS للمكون المعطى.

عند استخدام هذين المكونين معاً، يمكن وضع وسوم أو أزرار أو شروحات فوق الصور.

### الفرق بين content و contents

في Tutisella!، يعبّر هذان المعاملان عن نوعي بيانات مختلفين.

```dart
Block.center(
  content: .p('مكون واحد'),
)
```

```dart
Block.column(
  contents: [
    .p('المكون الأول'),
    .p('المكون الثاني'),
  ],
)
```

يقبل `content` كائن Block واحداً، بينما يقبل `contents` قائمة `List<Block>`.

[استعرض الشيفرة المصدرية | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. الأزرار

تُعرّف مكونات الأزرار في فئة `Button`.

| Block | الوصف |
|---|---|
| `.button()` | ينشئ زراً متعدد الأغراض وقابلاً للتخصيص. |
| `.normal()` | ينشئ زراً قياسياً. |
| `.submit()` | يبدأ عملية إرسال النموذج. |
| `.reset()` | يعيد عناصر النموذج إلى قيمها الابتدائية. |

```dart
Block.button(
  text: 'حفظ',
  onClick: (details) {
    showSuccessToast('تم الحفظ.');
  },
)
```

يمكنك أيضاً استخدام مكونات أخرى داخل الزر.

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('ملفي الشخصي'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

تم تحديد نوع HTML الافتراضي لدالة `.button()` ليكون `button`. لذلك، عند وضعها داخل نموذج، لا تنفذ عملية إرسال النموذج تلقائياً.

[استعرض الشيفرة المصدرية | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. مكونات الإدخال

تُستخدم مكونات الإدخال لاستلام أنواع مختلفة من البيانات من المستخدم.

| Block | الغرض من الاستخدام |
|---|---|
| `.input()` | تحديد نوع إدخال HTML مباشرةً |
| `.inputText()` | نص من سطر واحد |
| `.password()` | إدخال كلمة المرور |
| `.email()` | عنوان البريد الإلكتروني |
| `.number()` | قيمة رقمية |
| `.checkbox()` | اختيار قابل للتحديد |
| `.radio()` | اختيار واحد من ضمن مجموعة |
| `.range()` | اختيار رقمي عبر شريط التمرير |
| `.file()` | اختيار ملف |
| `.date()` | اختيار تاريخ |
| `.color()` | اختيار لون |
| `.hidden()` | حقل نموذج غير مرئي |
| `.textarea()` | نص متعدد الأسطر |
| `.select()` | قائمة اختيار |
| `.option()` | خيار داخل قائمة الاختيار |
| `.optionGroup()` | تجميع الخيارات |

### إدخال النص

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'اسم المستخدم الخاص بك',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

يمكنك قراءة القيمة التي أدخلها المستخدم لاحقاً عبر المعرّف ID أيضاً.

```dart
final username = State('username').getValue();
```

### قائمة الاختيار

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### مربع الاختيار

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

يمكن قراءة قيم حقول النص عبر `details.value`، بينما يمكن قراءة حالة العناصر القابلة للتحديد عبر `details.checked`.

تعمل عمليات التحقق التي تجريها مكونات الإدخال على جانب المتصفح على تحسين تجربة المستخدم. ويجب أيضاً التحقق من البيانات المرسلة إلى الخادم على جانب الخادم.

[استعرض الشيفرة المصدرية | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. مكونات النماذج

تُستخدم النماذج لتجميع مدخلات المستخدم المترابطة في وحدة منطقية متكاملة.

| Block | مقابل HTML | الوصف |
|---|---|---|
| `.form()` | `form` | ينشئ نموذجاً. |
| `.fieldset()` | `fieldset` | يجمع الحقول المترابطة. |
| `.legend()` | `legend` | يضيف عنواناً لمجموعة الحقول. |
| `.formLabel()` | `label` | يربط تسمية توضيحية بعنصر الإدخال. |
| `.output()` | `output` | يعرض نتيجة عملية ما. |

لننشئ نموذجاً بسيطاً للبحث عن كتاب.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('يرجى إدخال اسم كتاب.');
      return;
    }

    State('result').setText('الكتاب الذي تم البحث عنه: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'اسم الكتاب',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('بحث'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

يمنع `details.preventDefault()` سلوك إرسال النموذج الافتراضي للمتصفح. وبذلك يمكننا معالجة بيانات النموذج عبر Dart.

أما المعامل `forId` داخل `formLabel` فيؤسس رابطاً دلالياً بين التسمية وحقل الإدخال المعني. ويُعد هذا الرابط مهماً للزوار الذين يستخدمون لوحة المفاتيح وقارئات الشاشة.

[استعرض الشيفرة المصدرية | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. مكونات الوسائط

يدير Tutisella! الصور والأصوات ومقاطع الفيديو والرسوم المتجهية من خلال فئة `Media`.

| Block | الغرض من الاستخدام |
|---|---|
| `.icon()` | أيقونة متجهية جاهزة |
| `.image()` | صورة |
| `.video()` | مشغل فيديو |
| `.audio()` | مشغل صوت |
| `.source()` | مصدر وسائط بديل |
| `.track()` | ترجمة نصية ومسار نصوص |
| `.picture()` | مصادر صور مناسبة لظروف مختلفة |
| `.iframe()` | مستند HTML خارجي |
| `.canvas()` | مساحة رسم برمجية |
| `.svg()` | رسم متجهي |
| `.svgPath()` | مسار رسم SVG |

### استخدام الصور

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'الغلاف الأمامي للكتاب',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

يوفر المعامل `alt` البديل النصي للصورة. بينما تتيح خاصية `lazy` للمتصفح تأجيل تحميل الصورة.

### استخدام الأيقونات

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'ملف المستخدم',
)
```

تُنشأ الأيقونات الجاهزة في Tutisella! كمكونات SVG. يمكنك اختيار أوزان الأيقونات المختلفة المدعومة عبر `IconWeight`.

### استخدام الفيديو

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'ar',
      label: 'العربية',
    ),
  ],
)
```

- [الشيفرة المصدرية لـ Media](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [نظام الأيقونات](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [قائمة الأيقونات الجاهزة](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. مكونات القوائم

توجد عناصر مختلفة داخل HTML لإنشاء قوائم مرتبة، وغير مرتبة، وقوائم وصفية. يقدم Tutisella! هذه العناصر عبر فئة `ListView`.

| Block | مقابل HTML |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### قائمة مرتبة

```dart
Block.ordered(
  contents: [
    .item(text: 'قم بتثبيت Dart SDK.'),
    .item(text: 'أنشئ مشروعاً جديداً.'),
    .item(text: 'أضف حزمة Tutisella.'),
  ],
)
```

### قائمة ديناميكية

يمكنك تحويل قائمة بيانات مباشرةً إلى واجهة مستخدم باستخدام ميزات إنشاء المجموعات في Dart.

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### قائمة وصفية

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('يمثل صفحة ويب.'),
    .term('Block'),
    .definition('يمثل مكون واجهة مستخدم.'),
  ],
)
```

[استعرض الشيفرة المصدرية | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. مكونات الجداول

تُستخدم الجداول لعرض البيانات التي ترتبط بعلاقة صفوف وأعمدة.

| Block | مقابل HTML | المهمة |
|---|---|---|
| `.table()` | `table` | ينشئ جدولاً. |
| `.tableHead()` | `thead` | ينشئ قسم الترويسة. |
| `.tableBody()` | `tbody` | ينشئ قسم البيانات. |
| `.tableFoot()` | `tfoot` | ينشئ القسم السفلي. |
| `.tableRow()` | `tr` | ينشئ صفاً. |
| `.tableCell()` | `td` | ينشئ خلية بيانات. |
| `.tableHeader()` | `th` | ينشئ خلية ترويسة. |

```dart
Block.table(
  caption: 'قائمة الكتب',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'الكتاب', scope: 'col'),
        .tableHeader(text: 'المؤلف', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'طائر النمنمة'),
        .tableCell(text: 'رشاد نوري كنتكين'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'إينجه ممد'),
        .tableCell(text: 'ياشار كمال'),
      ],
    ),
  ],
)
```

يعرض الجدول المُنشأ البيانات التالية.

| الكتاب | المؤلف |
|---|---|
| طائر النمنمة | رشاد نوري كنتكين |
| إينجه ممد | ياشار كمال |

تنشئ دالة `Block.table()` أقسام HTML المعنية تلقائياً باستخدام المعاملات `headers` و`rows` و`footer`.

يمكنك الاستفادة من خاصيتي `colSpan` و`rowSpan` لدمج الخلايا.

[استعرض الشيفرة المصدرية | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. مكونات التنقل

تُستخدم مكونات التنقل لتمكين المستخدمين من الوصول إلى صفحات مختلفة وتنزيل الملفات.

| Block | الوصف |
|---|---|
| `.link()` | ينشئ رابطاً. |
| `.nav()` | يجمع روابط التنقل. |
| `.download()` | ينشئ رابط تنزيل ملف. |

```dart
Block.nav(
  label: 'القائمة الرئيسية',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'الصفحة الرئيسية'),
        .link('/books', text: 'الكتب'),
        .link('/about', text: 'من نحن'),
      ],
    ),
  ],
)
```

تنشئ دالة `Block.link()` عنصر HTML حقيقي من نوع `a`. ويمكن إدارة الروابط المناسبة عبر نظام التنقل على جانب العميل في Tutisella!.

عندما تريد استخدام سلوك التوجيه القياسي للمتصفح، يمكنك تفعيل المعامل `native`.

```dart
Block.link(
  'https://dart.dev',
  text: 'مستندات Dart',
  target: '_blank',
  native: true,
)
```

لإنشاء رابط تنزيل ملف:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'تنزيل الدليل',
  fileName: 'guide.pdf',
)
```

[استعرض الشيفرة المصدرية | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. مكون Markdown

يستطيع Tutisella! تحويل النصوص بصيغة Markdown مباشرةً إلى شجرة Block.

```dart
Block.markdown('''
# Tutisella!

هذا مثال على **Markdown**.

- العنصر الأول
- العنصر الثاني
- العنصر الثالث
''')
```

عند معالجة محتوى Markdown، يتم تنفيذ المراحل التالية.

1. يُقرأ النص بواسطة محلل Markdown.
2. تُحلل العناوين والفقرات والقوائم والمحتويات الأخرى.
3. تُحول العناصر المدعومة إلى كائنات Block.
4. يتم التحقق من عناوين الروابط والصور.
5. يُطبق تلوين البنية النحوية على كتل الشيفرات البرمجية المحددة لغتها.

يستفيد دعم Markdown من ملحقات GitHub Flavored Markdown. ويقيد Tutisella! العناصر المحللة بالوسوم التي يدعمها فقط.

يمكنك أيضاً قراءة ملف Markdown باستخدام `Assets.readFile()`.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

بعد ذلك يمكنك تمرير النص الناتج إلى الواجهة.

```dart
Block.markdown(content)
```

نظراً لأن عملية قراءة الملف غير متزامنة، يجب ألا تنفذ هذه العملية مباشرةً داخل `Page.builder` الذي يعمل بشكل متزامن.

[استعرض الشيفرة المصدرية | آلية Markdown](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. المكونات المتحركة

يوفر Tutisella! دوال Block متحركة لإنشاء انتقالات بين الخصائص البصرية للمكونات أثناء تغيّر الحالة.

| Block | الخاصية التي يتحكم بها |
|---|---|
| `.animatedOpacity()` | الشفافية |
| `.animatedScale()` | المقياس |
| `.animatedRotation()` | الدوران |
| `.animatedSlide()` | الحركة الأفقية والعمودية |
| `.animatedPadding()` | المسافة الداخلية |
| `.animatedContainer()` | عدة خصائص بصرية |
| `.animatedPositioned()` | الموضع والحجم |
| `.animatedAlign()` | المحاذاة |
| `.animatedSwitcher()` | تبديل المحتوى |
| `.animatedSize()` | تغيّر الحجم حسب المحتوى |
| `.animatedCrossFade()` | انتقال الشفافية بين مكونين |

لننشئ حركة شفافية بسيطة.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('مرحباً بالعالم!'),
      ),
      .button(
        text: 'تبديل الظهور',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

عند تحديث المتغير `visible`، يقوم `setState()` بإعادة تقييم الواجهة. ويشغّل المكون الذي تغيرت قيمة شفافيته الحركة وفقاً لخصائص الانتقال المعرّفة.

يمكن تهيئة مدة الحركات وسلوك الانتقال عبر فئة `Motion`.

- [الشيفرة المصدرية لـ AnimatedBlocks](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [الشيفرة المصدرية لـ Motion](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. سطح الألعاب

يوفر Tutisella! سطح ألعاب مخصصاً لإنشاء الألعاب ثنائية الأبعاد والرسومات في الوقت الفعلي.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

ينشئ هذا المكون عنصر HTML Canvas بسمات خاصة يمكن لمحرك الألعاب التعرف عليها.

تبدأ حلقة اللعبة باستخدام دالة `startGame()`.

```dart
startGame(
  'game',
  update: (game, delta) {
    // تحديث حالة اللعبة.
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

تدير دالة `update` منطق اللعبة، بينما تدير دالة `draw` عمليات الرسم. يمكنك استدعاء هذه الدالة بعد إنشاء سطح الألعاب، مثلاً داخل `pageStarted`.

[استعرض الشيفرة المصدرية | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. كيف يتحول Block إلى HTML؟

تقع دالة `toHTML()` في قلب آلية إنشاء الواجهة في Tutisella!.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

المخرج الناتج يكون كما يلي.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

هنا توجد عدة عمليات مهمة يجب الانتباه إليها.

### توليد المعرّفات

عندما لا يُعطى معرّف ID للمكون، يقوم Tutisella! بتوليد معرّف تلقائي بالاستفادة من موضع المكون داخل الشجرة.

```dart
Block.column(
  contents: [
    .h1('العنوان'),
    .p('الوصف'),
    .button(text: 'حفظ'),
  ],
)
```

إذا افترضنا أن هذه البنية هي أول مكون في المستوى الأعلى، فستتكون المعرّفات التلقائية بالشكل التالي.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

أما سمة `data-tutisella-id` فتحدد موضع المكون داخل الشجرة. ويستفيد إطار العمل من هذه المعلومة عند ربط مستمعي الأحداث بعناصر HTML المعنية.

قد تتغير المعرّفات التلقائية عندما يتغير ترتيب المكونات. يجب عليك إعطاء معرّف ID فريد وثابت بنفسك للمكونات التي ستديرها عبر `State`.

### معالجة النصوص

عند استخدام محارف ذات معنى خاص داخل HTML ضمن المحتوى النصي، يتم تحويلها إلى مقابلاتها المناسبة من محارف HTML.

على سبيل المثال:

```dart
Block.p('<strong>مرحباً</strong>')
```

يعرض هذا الاستخدام وسوم HTML للمستخدم كنص عادي. لإنشاء نص عريض، يجب عليك استخدام المكون المخصص لذلك.

```dart
Block.strong('مرحباً')
```

يضيف Tutisella! أيضاً نمط `white-space: pre-wrap` تلقائياً عند الحاجة للنصوص التي تحتوي على فواصل أسطر، أو علامات جدولة، أو مسافات متتالية.

### إنشاء المكونات الفرعية

إذا كان هناك كائنات Block أخرى داخل Block، فسيتم استدعاء دالة `toHTML()` لكل واحد منها.

تُنفذ هذه العملية في الشيفرة المصدرية بالشكل التالي.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

تستمر هذه العملية حتى يتم إنشاء جميع المكونات الفرعية.

في حال تمرير نص أو مكونات فرعية إلى عناصر HTML التي لا تقبل محتوى مثل `img` و`input` و`br` و`source`، يصدر إطار العمل تحذيراً ويتجاهل المحتوى المعني.

[استعرض الشيفرة المصدرية | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. نسخ كائنات Block وتحويلها

تقدم فئة Block دوال متنوعة لإنشاء مكونات جديدة من مكونات قائمة، ولتمثيل بيانات المكونات بصيغ مختلفة.

### copyWith()

ينشئ كائن Block جديداً عن طريق تعديل خصائص محددة من كائن Block حالي.

```dart
final original = Block.p(
  'النص الأول',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'النص الثاني',
);
```

لا يتغير نص الكائن `original`. بينما يستخدم الكائن `modified` النص الجديد مع الحفاظ على خصائص المظهر نفسها.

### toMap()

يحوّل الخصائص المدعومة لكائن Block إلى بنية `Map<String, dynamic>`.

```dart
final block = Block.h1(
  'مرحباً',
  id: 'title',
);

final map = block.toMap();
```

البيانات الناتجة:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "مرحباً"
}
```

### toJson()

يحوّل البيانات التي تنتجها `toMap()` إلى سلسلة نصية String بصيغة JSON.

```dart
final json = block.toJson();
```

لا يتم تضمين شيفرات Dart القابلة للتنفيذ مثل دوال الأحداث في هذا التحويل. وبالتالي، فإن مخرجات JSON لا تحفظ جميع سلوكيات التشغيل الخاصة بالمكون.

## 17. العلاقة بين كتل Block وإدارة الحالة

عندما تنشئ كائن Block، فإنك تعرّف كيف يجب أن تبدو الواجهة. أما المكون المعروض في المتصفح فهو عنصر DOM المُنشأ نتيجةً لهذا التعريف.

يحافظ Tutisella! على العلاقة بين هاتين البنيتين من خلال إدارة الحالة التفاعلية.

على سبيل المثال، لننشئ بطاقة كتاب قابلة لإعادة الاستخدام.

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        'لم يتم عرض المؤلف بعد.',
        id: 'author-$id',
      ),
      .button(
        text: 'عرض المؤلف',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

لنستخدم هذا المكون داخل الصفحة.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('مكتبتي'),

    bookCard(
      '42',
      'طائر النمنمة',
      'رشاد نوري كنتكين',
    ),

    bookCard(
      '57',
      'إينجه ممد',
      'ياشار كمال',
    ),
  ],
)
```

على الرغم من أن كل بطاقة كتاب يتم إنشاؤها بواسطة الدالة نفسها، فإنها تمتلك معرّفات مختلفة. وعندما ينقر المستخدم على زر البطاقة الأولى، يتم تحديث نص المكون ذي المعرّف `author-42` فقط.

سير العمل العام يكون كما يلي.

```text
تعريفات Block
       │
       ▼
إنشاء HTML
       │
       ▼
شجرة DOM للمتصفح
       │
       ▼
ربط مستمعي الأحداث
       │
       ▼
تفاعل المستخدم
       │
       ├── setState()
       │     └── إعادة تقييم شجرة الصفحة
       │
       └── State(id)
             └── تحديث المكون المعني
                      │
                      ▼
                تحديث DOM
```

عند استدعاء `setState()`، تتم إعادة تقييم شجرة Block الخاصة بالصفحة ومقارنتها مع DOM الحالي. أما في التعديلات المنفذة عبر `State(id)`، فيُجرى التعديل على المكون المعني ومكوناته الفرعية عند الحاجة.

تُعد هذه الفروق مهمة عند اختيار طريقة إدارة الحالة التي ستستخدمها، خاصةً في الصفحات التي تحتوي على عدد كبير من المكونات.

يمكنك الاطلاع على الشيفرات المصدرية للآليات المعنية من الملفات التالية.

- [الواجهة التفاعلية ونظام تحديث DOM](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [عمليات الحالة المنفذة على Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [إدارة حالة حقول الإدخال](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)