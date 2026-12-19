# بنية الصفحة

في تطبيقات الويب، يصل المستخدمون إلى محتويات مختلفة عبر زيارة عناوين متعددة. وتُعد الصفحة الرئيسية لموقع تسوق، وتفاصيل المنتج، والملف الشخصي للمستخدم، وسلة التسوق أمثلةً على هذه الحالة.

في Tutisella!، تُعرَّف كل صفحة من هذه الصفحات باستخدام فئة `Page`. وتُدار عبر هذه الفئة عنوان الصفحة ومحتواها ومظهرها ودورة حياتها وتفاعلاتها مع المتصفح.

في هذا القسم، سنستعرض بنية فئة `Page` والمعاملات التي تقبلها وكيفية إنشاء الصفحات.

## 1. تعريف صفحة

في أبسط صورة، يمكن إنشاء صفحة بالطريقة التالية.

```dart
Page(
  path: '/',
  builder: (data) {
    return [
      Block.h1('الصفحة الرئيسية'),
      Block.p('مرحباً بكم في موقعي.'),
    ];
  },
)
```

المعامل الإلزامي الوحيد في فئة `Page` هو قيمة `path`. ولكن لعرض محتوى ما، نحتاج أيضاً إلى تعريف دالة `builder`.

كما يمكن تعريف الصفحة داخل دالة Dart منفصلة.

```dart
Page homePage() {
  return Page(
    path: '/',
    builder: (data) {
      return [
        .h1('الصفحة الرئيسية'),
        .p('مرحباً بكم في موقعي.'),
      ];
    },
  );
}
```

بعد ذلك، يمكننا تسجيل الصفحة التي أنشأناها داخل `app.dart`.

```dart
List<Page> pages() => [
  homePage(),
];
```

مع نمو مشروعك، سيؤدي تعريف كل صفحة في ملف منفصل إلى زيادة قابلية قراءة الشيفرة المصدرية وسهولة صيانتها.

```text
bin/
├── my_app.dart
├── app.dart
└── app/
    └── pages/
        ├── home_page.dart
        ├── about_page.dart
        └── contact_page.dart
```

بنية المجلدات هذه مجرد اقتراح. لا تفرض Tutisella! أي إلزام بشأن المجلدات الفرعية التي تحفظ فيها صفحاتك.

## 2. معاملات Page

توفّر فئة `Page` معاملات متنوعة لإدارة الخصائص المختلفة للصفحة.

| المعامل | النوع | الوصف |
|---|---|---|
| `path` | `String` | يحدد عنوان الصفحة. |
| `builder` | `Function` | ينشئ واجهة الصفحة. |
| `decoration` | `Decoration?` | يحدد خصائص CSS لجسم الصفحة. |
| `theme` | `TutisellaTheme?` | يحدد السمة العامة للصفحة. |
| `isDarkTheme` | `bool?` | يدير إشعارات المتصفح المتعلقة بالسمة الداكنة. |
| `seo` | `Seo?` | يعرّف معلومات SEO الخاصة بالصفحة. |
| `imports` | `List<Import>?` | يضيف موارد خارجية إلى الصفحة. |
| `pageStarted` | `Function?` | يعمل عند بدء تشغيل الصفحة في جانب العميل. |
| `pageClosed` | `Function?` | يعمل عند إغلاق الصفحة الحالية أثناء الانتقال بين الصفحات داخل التطبيق. |
| `exportStatic` | `bool?` | يتيح تصدير الصفحة بشكل ثابت. |
| `cacheEnabled` | `bool` | يفعّل ذاكرة التخزين المؤقت للصفحة. |
| `cacheDuration` | `Duration` | يحدد المدة التي يمكن فيها الاحتفاظ بالصفحة في ذاكرة التخزين المؤقت. |
| `preloadEnabled` | `bool` | يتيح التحميل المسبق للصفحة. |
| `windowEvents` | `Map<String, EventCallback>` | يعرّف الأحداث الخاصة بنافذة المتصفح. |
| `documentEvents` | `Map<String, EventCallback>` | يعرّف الأحداث الخاصة بمستند HTML. |

إضافةً إلى هذه المعاملات، يمكن تعريف عدد كبير من أحداث المتصفح مباشرةً عبر فئة `Page`.

يمكنك الاطلاع على جميع معاملات الفئة وقيمها الافتراضية من خلال [الشيفرة المصدرية لـ Page](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart).

## 3. Path وعناوين الصفحات

يحدد `path` مسار URL الذي يمكن الوصول إلى الصفحة من خلاله.

```dart
Page(
  path: '/about',
  builder: (data) => [
    .h1('من نحن'),
  ],
)
```

يمكن الوصول إلى هذه الصفحة في بيئة التطوير عبر العنوان `http://localhost:8884/about`.

لنعرّف أكثر من صفحة.

```dart
List<Page> pages() => [
  Page(
    path: '/',
    builder: (_) => [
      .h1('الصفحة الرئيسية'),
    ],
  ),
  Page(
    path: '/about',
    builder: (_) => [
      .h1('من نحن'),
    ],
  ),
  Page(
    path: '/contact',
    builder: (_) => [
      .h1('اتصل بنا'),
    ],
  ),
];
```

تقارن Tutisella! عنوان الطلب الوارد بالصفحات المسجلة لتحديد الصفحة التي سيتم إنشاؤها.

| عنوان الطلب | الصفحة المعروضة |
|---|---|
| `/` | الصفحة الرئيسية |
| `/about` | من نحن |
| `/contact` | اتصل بنا |
| `/example` | 404 الصفحة غير موجودة |

عند تعريف عناوين الصفحات، انتبه لاستخدام الأحرف الكبيرة والصغيرة، وكذلك لحرف `/` في نهاية العنوان. ففي نظام التوجيه الحالي يُعد `/about` و `/about/` عنوانين مختلفين.

### عناوين الصفحات الديناميكية

لنفترض وجود آلاف الكتب المختلفة في تطبيق لبيع الكتب. وبدلاً من تعريف `Page` منفصل لكل كتاب، يمكننا استخدام عنوان متغيّر.

```dart
Page(
  path: '/books/:id',
  builder: (data) {
    final id = data['routeParams']['id'] as String;

    return [
      .h1('تفاصيل الكتاب'),
      .p('رقم الكتاب: $id'),
    ];
  },
)
```

التعبير `:id` داخل العنوان يعرّف معاملاً ديناميكياً.

| العنوان الذي تمت زيارته | قيمة `id` |
|---|---|
| `/books/1` | `1` |
| `/books/42` | `42` |
| `/books/abc` | `abc` |

تُمرَّر معاملات العناوين الديناميكية من نوع `String`. وإذا كنت تتوقع قيمة رقمية، فعليك تنفيذ عمليات التحويل والتحقق بنفسك.

```dart
final id = int.tryParse(data['routeParams']['id']);
```

يمكنك أيضاً تعريف أكثر من معامل ديناميكي.

```dart
Page(
  path: '/categories/:category/books/:id',
  builder: (data) {
    final params = data['routeParams'];

    return [
      .h1('الفئة: ${params['category']}'),
      .p('الكتاب: ${params['id']}'),
    ];
  },
)
```

عند زيارة العنوان `/categories/history/books/25`، يحتوي `routeParams` على البيانات التالية.

```json
{
  "category": "history",
  "id": "25"
}
```

تقيّم Tutisella! العناوين الثابتة أولاً، ثم العناوين الديناميكية. ولذلك عند تعريف `/books/new` و `/books/:id` معاً، فإن أي طلب إلى `/books/new` يتطابق مع الصفحة الثابتة.

تُنفَّذ هذه العمليات بواسطة الدوال `isDynamic` و `matchPath()` و `find()` في فئة `Page`.

[استعرض الشيفرة المصدرية | خوارزمية مطابقة الصفحات](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/page.dart#L144-L186)

## 4. دالة Builder

`builder` هي الدالة التي تنشئ محتوى الصفحة الذي سيُعرض للمستخدم.

تعريفها في الشيفرة المصدرية كالتالي.

```dart
final List<Block> Function(Map<String, dynamic> data)? builder;
```

يمكننا استخلاص ثلاث نتائج مهمة من هذا التعريف.

- تستقبل `builder` معاملاً من نوع `Map<String, dynamic>`.
- تُرجع `List<Block>`.
- هي دالة تعمل بشكل متزامن.

يمكنك استخدام الجمل الشرطية والحلقات والمتغيرات والدوال في Dart داخل Builder.

```dart
Page(
  path: '/books',
  builder: (data) {
    final books = [
      'طائر النمنمة',
      'مادونا ذات معطف الفرو',
      'إينجه ميميد',
    ];

    return [
      .h1('مكتبتي'),

      if (books.isEmpty)
        .p('لا توجد كتب بعد.'),

      for (final book in books)
        .p(book),
    ];
  },
)
```

في هذا المثال استفدنا من تعبيري `if` و `for` اللذين يمكن استخدامهما داخل المجموعات في Dart.

عندما نضيف كتاباً جديداً إلى القائمة ويُعاد تقييم الواجهة، سيظهر الكتاب الجديد تلقائياً ضمن المحتوى أيضاً.

لمزيد من المعلومات حول ميزات اللغة هذه، يمكنك مراجعة مستند [Dart Collections](https://dart.dev/language/collections).

### متى تعمل دالة Builder؟

يمكن استدعاء دالة `builder` عدة مرات خلال مدة تشغيل التطبيق.

على سبيل المثال:

- عند قيام الخادم بإنشاء مستند HTML الأول،
- عند قيام المتصفح بتجهيز الواجهة في جانب العميل،
- عند استدعاء `setState()`،
- عند تغيّر معلومات الشاشة التي تستخدمها الصفحة،
- عند حدوث انتقال إلى صفحة داخل التطبيق.

لذلك يجب تجنّب تنفيذ العمليات التي لا تريد تكرارها في كل مرة تُستدعى فيها `builder`.

الاستخدام التالي مثال على ذلك.

```dart
builder: (data) {
  Client.send('/api/visit', {});

  return [
    .h1('الصفحة الرئيسية'),
  ];
},
```

قد يؤدي هذا النهج إلى تكرار طلب HTTP نفسه كلما أعيد إنشاء الواجهة.

للعمليات التي تُنفَّذ مرة واحدة في جانب العميل يمكن تفضيل `pageStarted`، وللعمليات التي يبدأها المستخدم يمكن تفضيل دوال الأحداث المناسبة.

## 5. معامل data داخل Builder

يحمل معامل `data` المُمرَّر إلى دالة `builder` البيانات المطلوبة أثناء إنشاء الصفحة.

يمكن تحديد هذه البيانات من قِبل الخادم.

لنفترض مثلاً أن الخادم ينشئ الاستجابة التالية.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'age': 25,
    'isPremium': true,
  },
);
```

يمكننا استخدام هذه البيانات مباشرةً داخل الصفحة.

```dart
Page(
  path: '/profile',
  builder: (data) {
    final username = data['username'] as String? ?? 'زائر';
    final age = data['age'] as int?;
    final isPremium = data['isPremium'] == true;

    return [
      .h1(username),

      if (age != null)
        .p('العمر: $age'),

      if (isPremium)
        .strong('عضو مميز'),
    ];
  },
)
```

يجب استخدام `Server.getPage()` داخل دالة `handle` الخاصة بالخادم، ويجب أن يتطابق العنوان المُعطى مع عنوان الطلب.

كما يجب أن تكون البيانات المنقولة قابلة للتحويل إلى صيغة JSON.

### كيف تُنقل البيانات إلى المتصفح؟

تحوّل Tutisella! بيانات الصفحة القادمة من الخادم إلى صيغة JSON. ثم تضعها داخل عنصر `meta` في مستند HTML باستخدام UTF-8 و Base64.

```html
<meta name="tutisella-page-data" content="...">
```

تقرأ شيفرة JavaScript في جانب العميل هذه البيانات وتحوّلها مجدداً إلى كائنات Dart. وبذلك يتمكن الخادم والعميل من استخدام بيانات البداية نفسها.

**مهم من الناحية الأمنية:** Base64 هي طريقة ترميز ولا توفّر سرية. جميع المعلومات التي تضيفها إلى `data` يمكن قراءتها من قِبل المتصفح. وحتى القيمة التي لا تعرضها في الواجهة تبقى موجودة في مصدر HTML.

لهذا السبب، يجب ألّا تضيف كلمات المرور ومفاتيح API الخاصة والمعلومات التي ينبغي أن تبقى على الخادم فقط إلى داخل `data`.

التطبيقات ذات الصلة:

- [تجهيز بيانات الصفحة في جانب الخادم](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)
- [قراءة بيانات الصفحة في جانب العميل](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 6. تهيئة مظهر الصفحة

توفّر Tutisella! معاملي `decoration` و `theme` لإدارة مظهر الصفحة.

### Decoration

يحدد `Decoration` المُعطى للصفحة خصائص التنسيق لعنصر `body` في مستند HTML.

```dart
Page(
  path: '/',
  decoration: Decoration(
    display: .flex,
    flexDirection: .column,
    alignItems: .center,
    justifyContent: .center,
    minHeight: .vh(100),
    backgroundColor: Color(0x171717),
    scrollBar: ScrollBar(visible: false),
  ),
  builder: (_) => [
    .h1('مرحباً بالعالم!'),
    .p('أنا في منتصف الصفحة.'),
  ],
)
```

في هذا المثال، جرت محاذاة العناصر الواقعة مباشرةً أسفل الصفحة أفقياً وعمودياً في المنتصف.

### Theme

تحدد `TutisellaTheme` المظهر العام للمكونات المستخدمة داخل الصفحة.

```dart
final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  surface: Color(0x171717),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

يمكننا استخدام السمة التي أنشأناها في أكثر من صفحة.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('الصفحة الرئيسية'),
  ],
)
```

القيمة الافتراضية للمعامل `isDarkTheme` هي `true`. يتحكم هذا المعامل في إرسال البيانات الوصفية المتعلقة بنظام الألوان الداكن إلى المتصفح. أما ألوان السمة فتُضبط عبر `TutisellaTheme`.

[استعرض الشيفرة المصدرية | TutisellaTheme](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/theme.dart)

## 7. الموارد الخارجية و SEO

### Imports

قد ترغب في استخدام خطوط خارجية أو ملفات CSS أو مكتبات JavaScript داخل الصفحة.

يمكن تعريف هذه الموارد عبر معامل `imports`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono'),
    Import.css('/assets/styles.css'),
    Import.js('/assets/script.js'),
  ],
  builder: (_) => [
    .h1('الصفحة الرئيسية'),
  ],
)
```

تضيف Tutisella! الموارد المعرّفة إلى قسم `head` في مستند HTML.

وتشمل أنواع الموارد المدعومة `googleFont` و `localFont` و `css` و `js` و `favicon`.

[استعرض الشيفرة المصدرية | Import](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/assets/import.dart)

### SEO

يمكن أن تمتلك كل صفحة معلوماتها الخاصة بمحركات البحث ووسائل التواصل الاجتماعي.

```dart
Page(
  path: '/about',
  seo: const Seo(
    title: 'من نحن',
    description: 'معلومات حول فريقنا وأعمالنا.',
    language: 'ar',
    keywords: [
      'Tutisella',
      'Dart',
      'تطوير الويب',
    ],
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('من نحن'),
  ],
)
```

تدمج Tutisella! إعدادات SEO العامة المعرّفة داخل `Tutisella().init()` مع الإعدادات الخاصة بالصفحة.

وبذلك لا تحتاج إلى إعادة تعريف المعلومات المشتركة في جميع الصفحات كل مرة.

[استعرض الشيفرة المصدرية | Seo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

## 8. دورة حياة الصفحة

يُعد بدء عرض الصفحة وإغلاق الصفحة الحالية عند انتقال المستخدم إلى صفحة أخرى مرحلتين مهمتين يجب على التطبيق إدارتهما.

توفّر Tutisella! دالتي `pageStarted` و `pageClosed` لهذه العمليات.

```dart
Page(
  path: '/profile',

  pageStarted: () {
    print('تم بدء صفحة الملف الشخصي.');
  },

  pageClosed: () {
    print('تمت مغادرة صفحة الملف الشخصي.');
  },

  builder: (_) => [
    .h1('الملف الشخصي'),
  ],
)
```

### pageStarted

تُنفَّذ بعد تجهيز واجهة الصفحة في جانب العميل.

يمكن استخدامها في العمليات التالية.

- تنفيذ طلبات HTTP.
- قراءة البيانات من قاعدة البيانات المحلية.
- بدء الرسوم المتحركة.
- إنشاء مؤقّت.
- تحديث حالة مكون معيّن.

```dart
Page(
  path: '/profile',

  pageStarted: () async {
    final result = await Client.send('/api/profile', {});

    if (result == null) {
      State('username').setText('تعذّر جلب المعلومات.');
      return;
    }

    State('username').setText(
      result['username'] as String? ?? 'زائر',
    );
  },

  builder: (_) => [
    .h1('الملف الشخصي'),
    .p('جارٍ التحميل...', id: 'username'),
  ],
)
```

في هذا المثال، عند إنشاء الصفحة لأول مرة يظهر للمستخدم نص تحميل. وعند استلام استجابة الخادم يتحدث محتوى المكون المعني.

### pageClosed

تُنفَّذ عند مغادرة الصفحة الحالية أثناء الانتقالات بين الصفحات التي تديرها Tutisella! داخل التطبيق.

وهي مفيدة بشكل خاص لتحرير الموارد التي أنشأتها.

```dart
import 'dart:async';
import 'package:tutisella/tutisella.dart';

Timer? timer;

Page clockPage() {
  return Page(
    path: '/clock',

    pageStarted: () {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) {
          State('clock').setText(
            DateTime.now().toString(),
          );
        },
      );
    },

    pageClosed: () {
      timer?.cancel();
      timer = null;
    },

    builder: (_) => [
      .h1('الساعة'),
      .p('جارٍ التحضير...', id: 'clock'),
    ],
  );
}
```

عندما ينتقل المستخدم إلى صفحة أخرى يتوقف المؤقّت. وبذلك لا تستمر عمليات غير ضرورية في العمل من أجل صفحة لم تعد معروضة.

لا يُضمن عمل دالة `pageClosed` عند إغلاق تبويب المتصفح أو إعادة تحميل الصفحة بالكامل. لذلك لا ينبغي ربط عمليات حفظ البيانات الحرجة بهذه الدالة وحدها.

## 9. أحداث الصفحة

إلى جانب دوال دورة الحياة، يمكنك أيضاً الاستماع مباشرةً إلى الأحداث التي ينشئها المتصفح.

```dart
Page(
  path: '/',

  onResize: (details) {
    print('عرض الشاشة: ${Page.info.width}');
  },

  onOnline: (details) {
    print('تم الاتصال بالإنترنت.');
  },

  onOffline: (details) {
    print('انقطع الاتصال بالإنترنت.');
  },

  builder: (_) => [
    .h1('الصفحة الرئيسية'),
  ],
)
```

فيما يلي أحداث الصفحة الشائعة الاستخدام.

| الحدث | شرط الحدوث |
|---|---|
| `onLoad` | عند اكتمال تحميل الصفحة والموارد المرتبطة بها |
| `onResize` | عند تغيّر حجم نافذة المتصفح |
| `onScroll` | عند تمرير المستند |
| `onFocus` | عند حصول نافذة المتصفح على التركيز |
| `onBlur` | عند فقدان نافذة المتصفح للتركيز |
| `onOnline` | عند انتقال المتصفح إلى حالة الاتصال |
| `onOffline` | عند انتقال المتصفح إلى حالة عدم الاتصال |
| `onVisibilityChange` | عند تغيّر حالة ظهور المستند |
| `onHashChange` | عند تغيّر الجزء بعد علامة # في URL |
| `onPopState` | عند تغيّر السجل النشط في سجل المتصفح |
| `onBeforeUnload` | عندما يكون المستند على وشك الإغلاق أو إعادة التحميل |

لتعريف أحداث أكثر تخصيصاً، يمكنك الاستفادة من معاملي `windowEvents` و `documentEvents`.

يمكنك الوصول إلى معلومات تفصيلية حول آلية عمل أحداث المتصفح عبر مستند [MDN Web Events](https://developer.mozilla.org/en-US/docs/Web/Events).

## 10. الوصول إلى معلومات الصفحة عبر Page.info

`Page.info` هي خاصية ثابتة توفّر معلومات حول الصفحة الحالية وبيئة التشغيل.

لا تحتاج إلى إنشاء كائن `Page` جديد للوصول إلى هذه الخاصية.

```dart
final info = Page.info;
```

فعلى سبيل المثال، يمكننا تغيير محتوى الصفحة وفقاً لعرض شاشة المستخدم.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;

    return [
      .h1('الصفحة الرئيسية'),

      if (info.isMobile)
        .p('عرض الهاتف المحمول'),

      if (info.isTablet)
        .p('عرض الجهاز اللوحي'),

      if (info.isDesktop)
        .p('عرض سطح المكتب'),
    ];
  },
)
```

تتتبع Tutisella! معلومات الشاشة المقروءة داخل `builder`. وعندما تتغير إحدى هذه القيم، تضمن إعادة تقييم الواجهة.

| الخاصية | الوصف |
|---|---|
| `width`, `height` | أبعاد منطقة العرض في المتصفح |
| `screenWidth`, `screenHeight` | أبعاد الشاشة |
| `isMobile` | إذا كان العرض أقل من 768 بكسل |
| `isTablet` | إذا كان العرض بين 768 و 1024 بكسل |
| `isDesktop` | إذا كان العرض 1024 بكسل على الأقل |
| `isBrowser` | إذا كانت الشيفرة تعمل في بيئة المتصفح |
| `isDebugMode` | إذا كان وضع التطوير مفعّلاً |
| `isStatic` | إذا كانت الصفحة مُنشأة بشكل ثابت |
| `path` | مسار عنوان الصفحة الحالية |
| `queryParameters` | معاملات الاستعلام في URL |
| `seo` | معلومات SEO للصفحة الحالية |

نظراً لأن الأبعاد الحقيقية لشاشة المستخدم لا تكون معروفة بعد في جانب الخادم، تُستخدم قيم 1024×768 افتراضياً. وعندما يبدأ المتصفح بالعمل تُستخرج الأبعاد الحقيقية.

تستخدم `Page.info` تطبيقات مختلفة حسب المنصة.

- [فئة PageInfo](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info.dart)
- [تطبيق الخادم](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_server.dart)
- [تطبيق المتصفح](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page_info_web.dart)

## 11. التخزين المؤقت والتحميل المسبق

توفّر Tutisella! نظام تخزين مؤقت اختيارياً لتسريع الانتقال بين الصفحات.

```dart
Page(
  path: '/about',
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 10),
  builder: (_) => [
    .h1('من نحن'),
  ],
)
```

القيم الافتراضية لهذه الخصائص كالتالي.

| المعامل | القيمة الافتراضية |
|---|---|
| `cacheEnabled` | `false` |
| `preloadEnabled` | `false` |
| `cacheDuration` | 5 دقائق |

### التخزين المؤقت

عند تفعيل التخزين المؤقت، يمكن لـ Tutisella! حفظ استجابات الصفحات المناسبة في ذاكرة العميل.

أما بالنسبة للصفحات المُنشأة في جانب الخادم، فيُستفاد من آليتي `ETag` و `If-None-Match`. وإذا لم يتغير المحتوى، يمكن للخادم إرجاع استجابة `304 Not Modified`.

وبذلك يمكن تجنّب إعادة نقل محتوى HTML نفسه مرة أخرى.

### التحميل المسبق

يمكن استخدام الدالة التالية لتحميل صفحة يُرجّح أن يزورها المستخدم مسبقاً.

```dart
Navigator.preloadPage('/about');
```

لكي يعمل التحميل المسبق، يجب أن تكون خاصيتا `cacheEnabled` و `preloadEnabled` مفعّلتين في الصفحة المستهدفة.

لا تُخزَّن الصفحات التي تستخدم نظام الجلسة مؤقتاً وذلك لحماية البيانات الخاصة بالمستخدم.

يمكنك الاطلاع على تفاصيل هذه الآلية من خلال المصادر التالية.

- [Tutisella! Navigator](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigator_web.dart)
- [استجابات التخزين المؤقت للخادم](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/navigator/navigation_response.dart)
- [MDN | HTTP Caching](https://developer.mozilla.org/en-US/docs/Web/HTTP/Guides/Caching)

## 12. الصفحات الثابتة

يمكن تصدير الصفحات التي لا يتغير محتواها كثيراً والتي يمكن إنشاؤها بالطريقة نفسها لكل زائر بشكل ثابت.

```dart
Page(
  path: '/about',
  exportStatic: true,
  builder: (_) => [
    .h1('من نحن'),
    .p('معلومات حول فريقنا.'),
  ],
)
```

أثناء بناء نسخة الإنتاج، تُصدَّر هذه الصفحة إلى المسار التالي.

```text
build/static/about/index.html
```

يمكن للصفحات المُنشأة بشكل ثابت أيضاً دعم تفاعلات المستخدم عبر JavaScript. إلا أن العمليات التي تُنفَّذ في جانب الخادم تتطلب وجود خادم يعمل بشكل منفصل.

لا يمكن تصدير العناوين الديناميكية مثل `/products/:id` بشكل ثابت مباشرةً. إذ يجب أن يكون عنوان الصفحة محدداً مسبقاً أثناء التصدير الثابت.

[استعرض الشيفرة المصدرية | StaticExport](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/static_export.dart)

## 13. ماذا يحدث عند عدم العثور على الصفحة؟

عندما لا تعثر Tutisella! على صفحة تتطابق مع العنوان الذي تمت زيارته، فإنها تنشئ صفحة 404 افتراضية.

لتصميم صفحة الخطأ الخاصة بك، يمكنك تعريف Page بعنوان `/404`.

```dart
Page notFoundPage() {
  return Page(
    path: '/404',
    seo: const Seo(
      title: 'الصفحة غير موجودة',
      noIndex: true,
    ),
    builder: (_) => [
      .column(
        mainAlignment: .center,
        crossAlignment: .center,
        gap: .px(12),
        decoration: Decoration(
          minHeight: .vh(100),
        ),
        contents: [
          .h1('404'),
          .p('لم يتم العثور على الصفحة التي تبحث عنها.'),
          .link('/', text: 'العودة إلى الصفحة الرئيسية'),
        ],
      ),
    ],
  );
}
```

يكفي إضافة هذه الصفحة إلى دالة `pages()` مثل باقي صفحاتك.

```dart
List<Page> pages() => [
  homePage(),
  aboutPage(),
  notFoundPage(),
];
```

تستخدم Tutisella! هذه الصفحة للعناوين غير المطابقة وتحدد رمز حالة HTTP على أنه `404`.

أما في العناوين الديناميكية فهناك تفصيل مهم. عند تعريف المسار `/books/:id`، يُعد العنوان `/books/999` مطابقة صالحة للمسار. لكن إطار العمل لا يستطيع معرفة ما إذا كان يوجد كتاب برقم 999 في مصدر البيانات تلقائياً.

في مثل هذه الحالات، تقع على عاتق التطبيق مسؤولية التحقق من وجود السجل في جانب الخادم وإنشاء استجابة HTTP المناسبة.
