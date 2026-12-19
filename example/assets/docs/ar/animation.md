# فئة الرسوم المتحركة

عندما يلاحظ المستخدمون تغيّرًا في واجهة المستخدم، فإنّ انتقال التغيير بسلاسة بدلًا من حدوثه فجأةً يوفّر تجربةً مريحةً وواضحة. ومن الأمثلة على ذلك قائمةٌ منسدلة، أو تنبيهٌ يتلاشى، أو بطاقةٌ تنزلق من مكانها.

تستخدم Tutisella! نظام الرسوم المتحركة الخاص بالمتصفح لمثل هذه الحركات، ولا حاجة إلى أي مكتبة إضافية. يتكوّن نظام الرسوم المتحركة بالكامل من طبقتين.

| الطبقة | متى تُستخدم؟ |
|---|---|
| الكتل المتحركة | عندما تريد أن تنتقل الواجهة بسلاسة عند تغيّر قيمة ما. |
| الدالة `animate()` | عندما تريد تحريك كتلة بنفسك إطارًا بإطار. |

تستخدم كلتا الطبقتين الفئة `Motion`. لنتعرّف عليها أولًا.

> تُشرح تأثيرات الجسيمات والفيزياء في قسم [برمجة الألعاب](/docs/game). تركّز هذه الصفحة على رسوم واجهة المستخدم المتحركة.

## 1. فئة Motion

تُحدّد `Motion` مدة استمرار الحركة وكيفية تسارعها وتباطؤها.

```dart
const Motion(
  duration: Duration(milliseconds: 300),
  easing: 'ease-in-out',
)
```

| المعامل | النوع | الوصف |
|---|---|---|
| `duration` | `Duration` | مدة الحركة. القيمة الافتراضية هي 300 مللي ثانية. |
| `easing` | `String` | منحنى التسارع. يمكن أن يكون أي منحنى CSS. |

### الحركات الجاهزة

في معظم الحالات، لن تحتاج إلى كتابة المنحنى بنفسك.

| الحركة | المدة | الوصف |
|---|---|---|
| `Motion()` | 300 مللي ثانية | انتقال عام الأغراض، سلس في البداية والنهاية. |
| `Motion.linear()` | 300 مللي ثانية | يسير بسرعة ثابتة. |
| `Motion.smooth()` | 300 مللي ثانية | مطابق لـ `Motion()`. |
| `Motion.fast()` | 200 مللي ثانية | يبدأ بسرعة وينتهي بسلاسة. |
| `Motion.easeIn()` | 300 مللي ثانية | يبدأ ببطء. |
| `Motion.easeOut()` | 300 مللي ثانية | ينتهي ببطء. |
| `Motion.spring()` | نحو 700 مللي ثانية | يتوقف مع اهتزاز خفيف كالنابض. |
| `Motion.elastic()` | نحو 700 مللي ثانية | حركة نابض قوية. |
| `Motion.bounce()` | نحو 750 مللي ثانية | يتوقف مع ارتداد. |

يمكنك تغيير مدة الحركات الجاهزة.

```dart
Motion.fast(duration: Duration(milliseconds: 120))
```

### النابض والمرونة والارتداد

تأخذ هذه الحركات الثلاث السرعة والقوة بدلًا من المدة.

```dart
Motion.spring(speed: 1.5, bounce: 0.5)
Motion.elastic(speed: 1)
Motion.bounce(speed: 1, strength: 0.8)
```

| المعامل | النطاق | الوصف |
|---|---|---|
| `speed` | من 0.1 إلى 10 | كلما كبرت القيمة، قصرت مدة الحركة. |
| `bounce` | من 0 إلى 1 | يحدّد مقدار اهتزاز النابض. |
| `strength` | من 0 إلى 1 | يحدّد شدة الارتداد. |

يتم حصر القيم الخارجة عن النطاق تلقائيًا.

### كتابة منحنى مخصّص

يمكنك تمرير منحنى CSS مباشرةً.

```dart
Motion.custom(
  easing: 'cubic-bezier(0.2, 0, 0, 1)',
  duration: Duration(milliseconds: 400),
)
```

يمكنك أيضًا تعريف المنحنى كدالة Dart. تقوم `Motion.sampled` بقياس دالتك على فواصل محددة وتحويلها إلى منحنى يفهمه المتصفح.

```dart
Motion.sampled(
  duration: Duration(milliseconds: 500),
  curve: (t) => t * t,
)
```

يمثّل `t` تقدّم الحركة، ويأخذ قيمةً بين 0 و 1. يحدّد المعامل `samples` عدد القياسات؛ وقيمته الافتراضية 48 وتُحصر بين 2 و 120.

## 2. الكتل المتحركة

هذه هي الطريقة الأسهل. تغيّر قيمةً ما، وتتولى Tutisella! تنفيذ الانتقال بنفسها.

```dart
import 'package:tutisella/tutisella.dart';

bool visible = true;

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          mainAlignment: .center,
          crossAlignment: .center,
          gap: .px(16),
          contents: [
            .animatedOpacity(
              opacity: visible ? 1 : 0,
              motion: Motion.smooth(),
              content: .h1('مرحبًا!'),
            ),
            .button(
              text: 'إظهار / إخفاء',
              onClick: (details) {
                visible = !visible;
                setState();
              },
            ),
          ],
        ),
      ];
    },
  ),
];
```

عند الضغط على الزر تتغيّر قيمة `visible` وتُعيد `setState()` تقييم واجهة المستخدم. لا يختفي العنوان فجأةً، بل يتلاشى على مدى 300 مللي ثانية.

تُغلف الكتل المتحركة محتواها بعنصر `div` وتُعرّف انتقالًا لخاصية CSS المعنية. لذلك يمكنك وضع أي كتلة أخرى تريدها داخلها.

### المعاملات المشتركة

تمتلك جميع الكتل المتحركة معاملات مشتركة.

| المعامل | الوصف |
|---|---|
| `id` | معرّف الكتلة. اختياري. |
| `content` | المحتوى الذي سيتحرّك. إجباري. |
| `motion` | مدة الانتقال ومنحناه. القيمة الافتراضية هي `Motion()`. |

### قائمة الكتل

| الكتلة | الخاصية التي تغيّرها | المعاملات الخاصة |
|---|---|---|
| `animatedOpacity` | الشفافية | `opacity` (بين 0 و 1) |
| `animatedScale` | المقياس | `scale`، `origin` |
| `animatedRotation` | الدوران | `turns` (عدد الدورات الكاملة)، `origin` |
| `animatedSlide` | الانزلاق | `x`، `y` (بالبكسل) |
| `animatedPadding` | الحشوة الداخلية | `padding`، `top`، `right`، `bottom`، `left` |
| `animatedContainer` | عدة خصائص CSS | `decoration`، `properties` |
| `animatedPositioned` | الموضع والحجم | `left`، `right`، `top`، `bottom`، `width`، `height` |
| `animatedAlign` | المحاذاة | `x`، `y` (بين -1 و 1)، `decoration` |
| `animatedSwitcher` | تبديل المحتوى | `switchKey` |
| `animatedSize` | الحجم | `animateWidth` |
| `animatedCrossFade` | الانتقال بين محتويين | `showSecond`، `first`، `second` |

بعض الأمثلة.

```dart
.animatedScale(
  scale: hovered ? 1.2 : 1,
  motion: Motion.spring(),
  content: .p('كبّرني'),
)
```

```dart
.animatedRotation(
  turns: opened ? 0.5 : 0,
  content: .span('▼'),
)
```

```dart
.animatedSlide(
  x: 0,
  y: shown ? 0 : 40,
  motion: Motion.easeOut(),
  content: .p('يأتي من الأسفل'),
)
```

قيمة `turns` هي عدد الدورات الكاملة. القيمة 0.5 تعني نصف دورة، أي 180 درجة.

### animatedContainer

تأخذ هذه الكتلة كائن `Decoration` وتُنفّذ انتقالًا سلسًا لخصائص CSS المتغيّرة.

```dart
.animatedContainer(
  decoration: Decoration(
    width: .px(selected ? 200 : 100),
    height: .px(100),
    backgroundColor: selected ? Colors.turquoise : Color(0x444444),
  ),
  motion: Motion.smooth(),
  content: .p('صندوق'),
)
```

بشكل افتراضي، تتم مراقبة العرض والارتفاع والألوان والحدود والظل والمسافات والشفافية وخصائص التحويل. إذا أردت مراقبة خصائص محددة فقط، فاستخدم المعامل `properties`.

```dart
.animatedContainer(
  properties: ['background-color'],
  decoration: Decoration(
    backgroundColor: active ? Colors.turquoise : Color(0x444444),
  ),
  content: .p('انتقال اللون فقط'),
)
```

### animatedAlign

تتراوح قيمتا `x` و `y` بين -1 و 1. تمثّل `(-1, -1)` الزاوية العلوية اليسرى، و `(0, 0)` المنتصف، و `(1, 1)` الزاوية السفلية اليمنى.

```dart
.animatedAlign(
  x: right ? 1 : -1,
  y: 0,
  decoration: Decoration(
    width: .px(300),
    height: .px(80),
  ),
  content: .p('نقطة'),
)
```

## 3. تحريك تبدّل المحتوى

بعض الانتقالات لا تقتصر على قيمة واحدة فقط. لهذا الغرض توجد ثلاث كتل خاصة.

### animatedSwitcher

يتجدّد المحتوى بسلاسة عندما تتغيّر قيمة `switchKey`.

```dart
.animatedSwitcher(
  switchKey: 'sayfa-$pageIndex',
  motion: Motion.fast(),
  content: .p('الصفحة $pageIndex'),
)
```

طالما بقي المفتاح نفسه، فلن تعمل الرسوم المتحركة حتى لو تغيّر المحتوى. ولّد المفتاح باستخدام قيمة تصف المحتوى.

### animatedSize

عندما يطول المحتوى أو يقصر، لا يقفز الحجم فجأةً بل يتكيّف بسلاسة. وبشكل افتراضي، يُحرَّك الارتفاع فقط.

```dart
.animatedSize(
  motion: Motion.smooth(),
  animateWidth: false,
  content: .column(
    contents: [
      .p('العنوان'),
      if (expanded) .p('يظهر الشرح التفصيلي هنا.'),
    ],
  ),
)
```

### animatedCrossFade

يتلاشى أحد المحتويين بينما يظهر الآخر، ويتشارك الاثنان المساحة نفسها.

```dart
.animatedCrossFade(
  showSecond: loggedIn,
  first: .p('تسجيل الدخول'),
  second: .p('مرحبًا بك!'),
  motion: Motion.smooth(),
)
```

المحتوى المخفي لا يمكن النقر عليه، كما يُخفى عن قارئات الشاشة.

## 4. الحركة إطارًا بإطار باستخدام animate()

تُنفّذ الكتل المتحركة انتقالًا بين حالتين. وللحركات الأكثر تعقيدًا، استخدم الدالة `animate()`، مثل صندوق يهتز أو بطاقة تنساب إلى الشاشة.

تعثر `animate()` على الكتلة من خلال معرّفها (`id`). لذلك يجب أن تعطي الكتلة التي ستُحرّكها معرّف `id`.

```dart
.column(
  contents: [
    .p('هزّني', id: 'kutu'),
    .button(
      text: 'هزّ',
      onClick: (details) {
        animate(
          'kutu',
          motion: Motion(duration: Duration(milliseconds: 400)),
          frames: [
            MotionFrame(styles: {'transform': 'translateX(0)'}),
            MotionFrame(styles: {'transform': 'translateX(-12px)'}),
            MotionFrame(styles: {'transform': 'translateX(12px)'}),
            MotionFrame(styles: {'transform': 'translateX(0)'}),
          ],
        );
      },
    ),
  ],
)
```

هنا لا تحتاج إلى استدعاء `setState()`. لا تُعيد `animate()` بناء الواجهة، بل تُحرّك العنصر الموجود في المتصفح مباشرةً.

### MotionFrame

يُعرّف كل إطار قيم CSS في تلك اللحظة.

| المعامل | النوع | الوصف |
|---|---|---|
| `styles` | `Map<String, String>` | خصائص CSS وقيمها. إجباري. |
| `offset` | `double?` | موضع الإطار داخل الحركة. 0 للبداية و 1 للنهاية. |
| `easing` | `String?` | منحنى الجزء الذي يلي هذا الإطار. |

إذا لم يُمرّر `offset`، تُوزَّع الإطارات على مسافات متساوية. يجب تمرير إطارين على الأقل، وإلا فلن تبدأ الحركة.

```dart
frames: [
  MotionFrame(offset: 0, styles: {'opacity': '0'}),
  MotionFrame(offset: 0.8, styles: {'opacity': '1'}),
  MotionFrame(offset: 1, styles: {'opacity': '1'}),
]
```

### معاملات animate()

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `id` | إجباري | معرّف الكتلة التي ستتحرّك. |
| `frames` | إجباري | قائمة `MotionFrame`. |
| `motion` | `Motion()` | المدة والمنحنى. |
| `delay` | صفر | الانتظار قبل البدء. |
| `repeat` | `1` | عدد التكرارات. `0` يعني تكرارًا لا نهائيًا. |
| `direction` | `normal` | اتجاه الحركة. |
| `keepEnd` | `false` | إذا كانت `true`، يبقى العنصر في الإطار الأخير بعد انتهاء الحركة. |
| `respectReducedMotion` | `true` | يتخطى الحركة إذا كان المستخدم يفضّل تقليل الحركة. |

### الاتجاه

| القيمة | المعنى |
|---|---|
| `MotionDirection.normal` | من البداية إلى النهاية. |
| `MotionDirection.reverse` | من النهاية إلى البداية. |
| `MotionDirection.alternate` | ذهابًا وإيابًا بالتناوب. |
| `MotionDirection.alternateReverse` | إيابًا أولًا ثم ذهابًا. |

يُكتب صندوق يتنفّس إلى ما لا نهاية على النحو الآتي.

```dart
animate(
  'kutu',
  motion: Motion.smooth(duration: Duration(seconds: 1)),
  repeat: 0,
  direction: .alternate,
  frames: [
    MotionFrame(styles: {'scale': '1'}),
    MotionFrame(styles: {'scale': '1.1'}),
  ],
);
```

### البقاء في الإطار الأخير عند انتهاء الحركة

بشكل افتراضي، يعود العنصر إلى حالته السابقة عند انتهاء الحركة. إذا أردت بقاءه في حالته النهائية، فاستخدم `keepEnd: true`.

```dart
animate(
  'kart',
  keepEnd: true,
  frames: [
    MotionFrame(styles: {'opacity': '0', 'translate': '0 24px'}),
    MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
  ],
);
```

### حركة جديدة على الكتلة نفسها

عند استدعاء `animate()` جديد على كتلة، تُلغى الحركة السابقة على تلك الكتلة. وبذلك لا تتعارض حركتان في الوقت نفسه.

## 5. التحكم عبر MotionPlayer

تُعيد `animate()` كائن `MotionPlayer`. يمكنك حفظه وإدارة الحركة من خلاله. وبما أن الدالة تُعيد `Future`، فيُنتظر إكمالها باستخدام `await`.

```dart
MotionPlayer? oyuncu;

.button(
  text: 'تشغيل',
  onClick: (details) async {
    oyuncu = await animate('kutu', frames: kareler, repeat: 0);
  },
),
.button(
  text: 'إيقاف مؤقت',
  onClick: (details) => oyuncu?.pause(),
),
```

| العضو | الوصف |
|---|---|
| `finished` | `Future<bool>` يكتمل عند انتهاء الحركة. يُعيد `true` عند الانتهاء الطبيعي و `false` عند الإلغاء. |
| `isPlaying` | هل الحركة قيد التشغيل حاليًا؟ |
| `pause()` | يوقف الحركة مؤقتًا. |
| `resume()` | يستأنف من الموضع الذي توقفت عنده. |
| `reverse()` | يعكس الاتجاه. |
| `cancel()` | يلغي الحركة، ويعود العنصر إلى حالته السابقة. |
| `finish()` | يقفز فورًا إلى الإطار الأخير. |
| `seek(zaman)` | ينتقل إلى اللحظة المحددة. |
| `setSpeed(hız)` | يغيّر سرعة التشغيل. 1 تعني السرعة العادية و 2 تعني الضعف. |

إذا أردت تنفيذ إجراء ما عند انتهاء الحركة، يكفي انتظار قيمة `finished`.

```dart
final oyuncu = await animate('kutu', frames: kareler);
final bitti = await oyuncu?.finished ?? false;
if (bitti) {
  print('اكتملت الحركة.');
}
```

### إيقاف كتلة واحدة

```dart
stopAnimation('kutu');
stopAllAnimations();
```

تلغي `stopAnimation` حركات كتلة واحدة، بينما تلغي `stopAllAnimations` جميع الحركات في الصفحة.

## 6. الحركة على منحنى باستخدام MotionPath

تُولّد `MotionPath.quadratic` إطارات جاهزة لمسار مقوّس بين نقطة البداية ونقطة النهاية. وتُحدّد نقطة التحكم الاتجاه الذي ينحني نحوه المسار.

```dart
animate(
  'top',
  motion: Motion.easeOut(duration: Duration(milliseconds: 800)),
  frames: MotionPath.quadratic(
    startX: 0,
    startY: 0,
    controlX: 120,
    controlY: -160,
    endX: 240,
    endY: 0,
  ),
);
```

الإحداثيات بوحدة البكسل وتُحسب نسبةً إلى موضع الكتلة الحالي. يمكنك تحديد عدد إطارات المنحنى عبر `samples`؛ والقيمة الافتراضية 32 وتُحصر بين 2 و 120.

## 7. الحركة المتسلسلة والمتزامنة باستخدام MotionTimeline

لتشغيل عدة حركات بشكل منظّم، تُستخدم `MotionTimeline`. كل خطوة هي دالة تبدأ حركة.

### متسلسلة

```dart
final zaman = MotionTimeline([
  () => animate('a', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
  () => animate('b', frames: [
    MotionFrame(styles: {'opacity': '0'}),
    MotionFrame(styles: {'opacity': '1'}),
  ]),
]);
await zaman.play();
```

عندما تنتهي `a` تبدأ `b`.

### متزامنة

```dart
await zaman.play(parallel: true);
```

تبدأ جميع الخطوات في الوقت نفسه.

تُعيد `play()` كائن `Future<bool>`. تُعطي `true` إذا اكتملت جميع الخطوات دون انقطاع، وتُعطي `false` إذا أُلغيت إحداها أو تعذّر العثور عليها. وإذا استدعيت `play()` مجددًا بينما الخط الزمني يعمل بالفعل، فإنها تُعيد `false` فورًا.

| العضو | الوصف |
|---|---|
| `play({parallel})` | يبدأ الخط الزمني. |
| `pause()` | يوقف الخطوات الجارية مؤقتًا. |
| `resume()` | يستأنف الخطوات المتوقفة مؤقتًا. |
| `cancel()` | يلغي الخط الزمني والخطوات الجارية. |

## 8. تفضيل تقليل الحركة

يفعّل بعض المستخدمين إعداد "تقليل الحركة" في أنظمة تشغيلهم لأن المحتوى المتحرك يزعجهم. وتحترم Tutisella! هذا الإعداد.

- تُطبّق استدعاءات `animate()` دفعةً واحدة دون مدة أو تأخير إذا كان الإعداد مفعّلًا.
- يتم تخطي انتقالات `animatedSwitcher` و `animatedSize`.

إذا كانت الحركة تحمل معلومةً ويجب رؤيتها في كل الأحوال، يمكنك تمرير `respectReducedMotion: false`. لكن افعل ذلك فقط عند الضرورة الفعلية.

## 9. الخادم والعميل

تعمل الرسوم المتحركة في المتصفح.

- تُولّد القيم الابتدائية للكتل المتحركة على الخادم بصيغة HTML.
- لا تفعل `animate()` و `stopAnimation()` و `stopAllAnimations()` شيئًا على الخادم، وتُعيد `animate()` القيمة `null` على الخادم.

لذلك استدعِ الدالة `animate()` داخل دوال الأحداث أو داخل `pageStarted`. إذا استدعيتها أثناء إنشاء الصفحة، أي داخل `builder`، فلن يحدث شيء لأن العنصر لم يصبح في المتصفح بعد.

```dart
Page(
  path: '/',
  pageStarted: () {
    animate(
      'baslik',
      frames: [
        MotionFrame(styles: {'opacity': '0', 'translate': '0 16px'}),
        MotionFrame(styles: {'opacity': '1', 'translate': '0 0'}),
      ],
    );
  },
  builder: (data) => [
    .h1('مرحبًا بك', id: 'baslik'),
  ],
)
```

## 10. الأخطاء الشائعة

**الحركة لا تعمل أبدًا.**
تأكّد من أن قيمة `id` التي تمرّرها إلى `animate()` مطابقة لـ `id` الكتلة. المعرّف غير الموجود لا يُصدر خطأً، بل يُعيد `null` فقط.

**لا يظهر أي انتقال في الكتلة المتحركة.**
تأكّد من استدعاء `setState()` بعد تغيير القيمة. وتحقق أيضًا من تغيّر المعامل الصحيح مثل `opacity` لـ `animatedOpacity` و `scale` لـ `animatedScale`.

**تعود الكتلة إلى حالتها السابقة بعد انتهاء الحركة.**
استخدم `keepEnd: true`.

**مرّرت إطارًا واحدًا ولم تبدأ الحركة.**
يلزم وجود كائني `MotionFrame` على الأقل.

**الحركة قاسية جدًا.**
جرّب `Motion.smooth()` أو `Motion.easeOut()` بدلًا من `Motion.spring()`. ويكفي إبقاء المدة بين 200 و 400 مللي ثانية لمعظم الواجهات.

**لا تظهر الرسوم المتحركة لدى بعض المستخدمين أبدًا.**
قد يكون إعداد تقليل الحركة مفعّلًا في نظام تشغيل المستخدم. هذا هو السلوك المتوقّع.