# التصميم المتجاوب

عندما تصمم تطبيق ويب لشاشات الحاسوب العريضة فقط، سيواجه مستخدمو الهواتف والأجهزة اللوحية نصوصا متجاوزة للحدود وقوائم مكسورة.

تجمع Tutisella! بين وحدة القياس `pxResponsive` وبنية `Page.info` التفاعلية لتمكينك من إدارة مقاسات الأجهزة دون كتابة استعلامات وسائط CSS إضافية.

## 1. كيف تُحدَّد نقاط توقف الشاشة؟

تصنف Tutisella! نوع الجهاز إلى ثلاث فئات بالاعتماد على عرض المتصفح (`window.innerWidth`).

| الخاصية | الشرط (المتصفح) | القيمة الافتراضية للخادم |
|---|---|---|
| `Page.info.isMobile` | `width < 768` | `false` |
| `Page.info.isTablet` | `width >= 768` و `width < 1024` | `false` |
| `Page.info.isDesktop` | `width >= 1024` | `true` |

إلى جانب ذلك، يمكن قراءة معلومات الاتجاه واللمس أيضا.

```dart
final info = Page.info;
if (info.isPortrait) {
  print('شاشة عمودية: ${info.width}x${info.height}');
}
```

## 2. قياس متجاوب في سطر واحد مع pxResponsive

تدعم جميع فئات CSS المعتمدة على البكسل مثل `Margin` و `Padding` و `Width` و `Height` و `FontSize` و `Gap` المنشئ `.pxResponsive(...)`.

```dart
Block.column(
  decoration: Decoration(
    width: .pxResponsive(
      isDesktop: 960,
      isTablet: 680,
      isMobile: 340,
    ),
    padding: .pxResponsive(
      isDesktop: 32,
      isMobile: 16,
    ),
    gap: .pxResponsive(
      isDesktop: 24,
      isTablet: 16,
      isMobile: 12,
    ),
  ),
  contents: [
    .h1(
      'عنوان متجاوب',
      decoration: Decoration(
        fontSize: .pxResponsive(isDesktop: 48, isTablet: 36, isMobile: 26),
      ),
    ),
    .p('تتحدث المقاسات تلقائيا عند تغير حجم الشاشة.'),
  ],
)
```

### ترتيب وراثة القيم

لا يلزم تمرير المعاملات الثلاثة جميعها. إذا لم يتم تحديد قيمة لجهاز معين، تستخدم Tutisella! القيمة الأخرى وفق ترتيب أولوية محدد، وإذا لم يتم تمرير أي منها فترجع `0`.

| الجهاز النشط | ترتيب البحث |
|---|---|
| الهاتف (`isMobile`) | `isMobile` -> `isTablet` -> `isDesktop` -> `0` |
| الجهاز اللوحي (`isTablet`) | `isTablet` -> `isMobile` -> `isDesktop` -> `0` |
| سطح المكتب (`isDesktop`) | `isDesktop` -> `isTablet` -> `isMobile` -> `0` |

على سبيل المثال، إذا مرّرت `isDesktop: 32` و `isMobile: 16` فقط، ففي الجهاز اللوحي يتم البحث أولا عن `isTablet`؛ وبما أنه فارغ يأخذ قيمة `isMobile` (`16`). وإذا مرّرت `isMobile: 12` فقط فسيتم استخدام `12` في جميع الأجهزة.

## 3. تغيير التخطيط باستخدام Page.info

يمكنك تغيير بنية المكونات نفسها وفق عرض الشاشة، وليس المقاسات فقط. ومن أشهر الأمثلة على ذلك ترتيب البطاقات التي تظهر جنبا إلى جنب (`row`) على سطح المكتب لتظهر الواحدة تلو الأخرى (`column`) على الهاتف.

```dart
Page(
  path: '/',
  builder: (data) {
    final info = Page.info;
    final items = [
      _kart('إعداد سريع'),
      _kart('لغة Dart موحدة'),
      _kart('SEO تلقائي'),
    ];
    if (info.isMobile) {
      return [
        .column(gap: .px(12), contents: items),
      ];
    }
    return [
      .row(mainAlignment: .center, gap: .px(20), contents: items),
    ];
  },
)
```

> بمجرد قراءة `Page.info` داخل `builder`، تسجّل Tutisella! هذه التبعية. وعند تغيير حجم نافذة المتصفح (`resize` أو `orientationchange`)، يعاد رسم الصفحة تلقائيا.

## 4. جميع خصائص Page.info المتاحة

| الخاصية | النوع | الوصف |
|---|---|---|
| `width` / `height` | `int` | عرض مساحة العرض وارتفاعها بالبكسل. |
| `screenWidth` / `screenHeight` | `int` | عرض شاشة الجهاز الفعلية وارتفاعها. |
| `devicePixelRatio` | `double` | نسبة كثافة البكسل في الشاشة. |
| `isMobile` / `isTablet` / `isDesktop` | `bool` | تصنيف الجهاز حسب عرض الشاشة. |
| `isLandscape` / `isPortrait` | `bool` | اتجاه الشاشة الأفقي أو العمودي. |
| `isTouch` | `bool` | هل يدعم الجهاز الإدخال باللمس أم لا. |
| `prefersDarkMode` | `bool` | تفضيل المستخدم للوضع الداكن. |
| `prefersReducedMotion` | `bool` | تفضيل تقليل الحركة. |
| `isOnline` / `isVisible` / `isFocused` | `bool` | حالة الاتصال بالشبكة، وظهور التبويب، وحالة التركيز. |

## 5. سلوك الخادم والعميل

عند إنشاء استجابة HTML الأولى على الخادم، لا يكون عرض شاشة المتصفح الفعلي معروفا بعد. لذلك تعمل `Page.info` على جهة الخادم بقيم افتراضية (`width: 1024`, `height: 768`, `isDesktop: true`).

عند فتح الصفحة في المتصفح، يقيس العميل عرض الشاشة الفعلي. وإذا اختلف حجم المتصفح عن التصيير الأولي، يتم تحديث الواجهة بسرعة.

> بدلا من إجراء حسابات بكسل كبيرة ثابتة على الخادم، فإن استخدام مقاسات مرنة مثل `.percent(90)` أو `maxWidth: .px(500)` أو `.pxResponsive(...)` يقلل القفزة البصرية عند الفتح الأول إلى أدنى حد.

## 6. أخطاء شائعة

**صغّرت النافذة ولكن `Page.info.isMobile` لم تتغير.**
بدلا من حفظ قيمة `Page.info` في متغير عام خارج الصفحة، اقرأها بشكل مباشر متجدد داخل دالة `builder` أو `schema`.

**لا يتم رسم واجهة الهاتف على الخادم.**
نظرا لأن عرض الشاشة غير معروف أثناء طلب الخادم، يتم دائما توليد HTML الأولي بإعدادات سطح المكتب الافتراضية، ثم ينتقل إلى مقاس الجهاز الفعلي عند تحميل العميل.

**لم أتمكن من تمرير قيمة نسبة مئوية داخل `pxResponsive`.**
صُممت `pxResponsive` لقيم البكسل فقط. للنسب المئوية أو وحدات إطار العرض، استخدم `.percent(...)` أو `.vw(...)` أو نهج `Page.info.isMobile ? .percent(90) : .px(500)`.

## الملخص

| الحاجة | الاستخدام |
|---|---|
| تحديد مقاس بكسل حسب الجهاز | `.pxResponsive(isDesktop:, isTablet:, isMobile:)` |
| رسم شجرة كتل مختلفة على الهاتف | `if (Page.info.isMobile)` |
| الحصول على العرض في الوقت الفعلي | `Page.info.width` |
| التحقق من الوضع الداكن للنظام | `Page.info.prefersDarkMode` |
| التحقق من حساسية الحركة | `Page.info.prefersReducedMotion` |