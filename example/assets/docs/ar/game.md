# برمجة الألعاب

يمكنك داخل Tutisella! تطوير ألعاب متصفح ثنائية الأبعاد إلى جانب مواقع الويب وواجهات المستخدم.

تقدم Tutisella! آليات متنوعة قد تحتاجها أثناء عملية تطوير الألعاب، مثل سطح الرسم، وحلقة اللعبة، وعناصر التحكم عبر لوحة المفاتيح، ودعم شاشات اللمس، وحسابات الفيزياء، واكتشاف التصادمات، وتأثيرات الجسيمات.

في هذا القسم سنستعرض كيفية عمل هذه الآليات، وسنطوّر لعبة قابلة للعب باستخدام ما نتعلمه.

## 1. معمارية الألعاب في Tutisella!

عند تطوير لعبة ويب نحتاج إلى نموذج عمل يختلف عن واجهات المستخدم التقليدية.

في تطبيقات الويب العادية يتم تحديث الواجهة عادةً نتيجة تفاعل المستخدم أو تغيّر البيانات. أما في اللعبة، فيتم تقييم مواقع الكائنات وحالاتها الفيزيائية ومظاهرها باستمرار.

يوفر نظام الألعاب في Tutisella! البُنى التالية لتنفيذ هذه العمليات.

| الفئة أو الدالة | المهمة |
|---|---|
| `Block.gameSurface()` | ينشئ سطح اللعبة. |
| `startGame()` | يبدأ حلقة اللعبة. |
| `GameLoop` | يدير حلقة اللعبة ومدخلات المستخدم. |
| `GameCanvas` | ينفذ عمليات الرسم ثنائية الأبعاد. |
| `PhysicsWorld` | يدير محاكاة الفيزياء. |
| `PhysicsBody` | يمثل كائنات اللعبة الفيزيائية. |
| `PhysicsCollision` | يحمل معلومات التصادم. |
| `ParticleEmitter` | ينشئ تأثيرات الجسيمات. |
| `getGame()` | يصل إلى حلقة لعبة تم بدؤها مسبقًا. |
| `stopGame()` | يوقف اللعبة المحددة. |
| `stopAllGames()` | يوقف جميع حلقات الألعاب. |

توجد هذه البُنى داخل حزمة Tutisella! نفسها. لست بحاجة إلى تثبيت مكتبة ألعاب إضافية لتطوير لعبة ثنائية الأبعاد أساسية.

## 2. إنشاء سطح اللعبة

أولًا نحتاج إلى إنشاء مساحة تُعرض فيها لعبتنا.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
)
```

تنشئ الدالة `gameSurface()` عنصر HTML `canvas` داخل المتصفح.

يُعد Canvas عنصر HTML يمكننا الرسم عليه برمجيًا عبر JavaScript.

| المعامل | النوع | الافتراضي | الوصف |
|---|---|---|---|
| `id` | `String` | إلزامي | يحدد معرّف سطح اللعبة. |
| `width` | `int` | `800` | يحدد عرض مساحة الرسم. |
| `height` | `int` | `600` | يحدد ارتفاع مساحة الرسم. |
| `decoration` | `Decoration?` | `null` | ينسّق مظهر CSS لسطح اللعبة. |

كما هو الحال مع بُنى Block الأخرى، يمكنك تخصيص مظهر سطح اللعبة أيضًا.

```dart
Block.gameSurface(
  id: 'my-game',
  width: 800,
  height: 600,
  decoration: Decoration(
    borderRadius: .px(16),
  ),
)
```

تطبق Tutisella! خصائص CSS التالية افتراضيًا على سطح اللعبة.

```css
display: block;
max-width: 100%;
height: auto;
touch-action: none;
```

تساعد هذه الخصائص على تكيّف سطح اللعبة مع الشاشات الضيقة وإدارة تفاعلات اللمس.

### نظام الإحداثيات

نقطة بداية نظام الإحداثيات على Canvas هي الزاوية العلوية اليسرى.

```text
(0, 0) ──────────────────────► X
   │
   │
   │           (400, 300)
   │                ●
   │
   │
   ▼
   Y                       (800, 600)
```

- كلما زادت قيمة `x` يتحرك الكائن نحو اليمين.
- كلما نقصت قيمة `x` يتحرك الكائن نحو اليسار.
- كلما زادت قيمة `y` يتحرك الكائن نحو الأسفل.
- كلما نقصت قيمة `y` يتحرك الكائن نحو الأعلى.

مركز سطح لعبة بأبعاد 800 × 600 هو الإحداثي `(400, 300)`.

[استعراض الكود المصدري | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

[MDN | Canvas API](https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API)

## 3. بدء لعبتنا الأولى

بعد إنشاء سطح اللعبة يمكننا بدء حلقة اللعبة باستخدام الدالة `startGame()`.

يمكنك استخدام المثال التالي داخل `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: () {
      startGame(
        'my-game',

        update: (game, delta) {
          // منطق اللعبة
        },

        draw: (game) {
          final canvas = game.canvas;

          canvas.clear('#171717');

          canvas.circle(
            400,
            300,
            40,
            color: '#40E0D0',
          );
        },
      );
    },

    builder: (data) => [
      Block.gameSurface(
        id: 'my-game',
        width: 800,
        height: 600,
      ),
    ],
  ),
];
```

عند تشغيل هذا المثال سترى دائرة فيروزية في وسط خلفية داكنة اللون.

انتبه هنا إلى أننا استدعينا الدالة `startGame()` داخل `pageStarted`.

يحتاج نظام الألعاب إلى عنصر Canvas في المتصفح. ولأن `pageStarted` يعمل بعد تجهيز الصفحة على جانب العميل، فإنه يمثل نقطة مناسبة لبدء حلقة اللعبة.

ونظرًا لإمكانية تشغيل دالة `builder` أكثر من مرة، يجب ألا تبدأ حلقة اللعبة مباشرةً داخل `builder`.

## 4. كيف تعمل حلقة اللعبة؟

أحد المفاهيم الأساسية في برمجة الألعاب هو مفهوم **Game Loop**، أي **حلقة اللعبة**.

طالما كانت اللعبة قيد التشغيل، تتكرر العمليات التالية عادةً.

```text
بدء اللعبة
       │
       ▼
قراءة مدخلات المستخدم
       │
       ▼
تحديث منطق اللعبة
       │
       ▼
تنفيذ حسابات الفيزياء
       │
       ▼
تقييم التصادمات
       │
       ▼
رسم المشهد
       │
       └──────► تكرار الحلقة
```

تنظم Tutisella! هذه العمليات عبر دالتين أساسيتين.

```dart
startGame(
  'my-game',
  update: (game, delta) {},
  draw: (game) {},
);
```

### التحديث (Update)

تُعد دالة `update` مسؤولة عن تحديث حالة اللعبة.

يمكنك تنفيذ العمليات التالية داخل هذه الدالة.

- تحريك اللاعب.
- معالجة مدخلات لوحة المفاتيح واللمس.
- تحديث مواقع الأعداء.
- التقدم في محاكاة الفيزياء.
- حسابات النقاط والأرواح.
- التحقق من شروط الفوز أو الخسارة في اللعبة.

### الرسم (Draw)

تُعد دالة `draw` مسؤولة عن رسم الحالة الحالية للعبة.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#FFFFFF',
  );
},
```

إذا لم يتم مسح Canvas قبل كل عملية رسم، فقد تبقى الكائنات المرسومة في الإطارات السابقة ظاهرة على السطح.

في بعض التأثيرات البصرية يمكن استخدام هذا السلوك عمدًا.

### معاملات StartGame

```dart
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
})
```

| المعامل | الوصف |
|---|---|
| `id` | معرّف سطح اللعبة. |
| `update` | الدالة التي تحدّث منطق اللعبة. |
| `draw` | الدالة التي تنشئ صورة اللعبة. |
| `updatesPerSecond` | عدد التحديثات المنطقية المستهدفة في الثانية. |
| `maxStepsPerFrame` | الحد الأقصى لعدد التحديثات التي يمكن تنفيذها في إطار عرض واحد. |

يجب أن تكون قيمة `updatesPerSecond` بين 1 و240، وقيمة `maxStepsPerFrame` بين 1 و30.

عند استخدام إعدادات غير صالحة أو عند عدم العثور على عنصر Canvas، قد تُرجع `startGame()` القيمة `null`.

[استعراض الكود المصدري | حلقة اللعبة](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart)

## 5. Delta Time ومعدل الإطارات (FPS)

من الأخطاء الشائعة في برمجة الألعاب ربط مقدار الحركة مباشرةً بعدد الإطارات المعروضة.

لنلقِ نظرة على الكود التالي.

```dart
double playerX = 0;

draw: (game) {
  playerX += 5;
},
```

سيتحرك اللاعب بمقدار 5 وحدات في كل إطار رسم.

| FPS | المسافة المقطوعة في ثانية واحدة |
|---|---|
| 30 FPS | 150 وحدة |
| 60 FPS | 300 وحدة |
| 120 FPS | 600 وحدة |

في هذه الحالة ستعمل اللعبة بسرعات مختلفة على الأجهزة ذات معدلات العرض المختلفة.

لحل هذه المشكلة يمكننا استخدام حسابات حركة معتمدة على الزمن.

```dart
double playerX = 0;
double speed = 300;

update: (game, delta) {
  playerX += speed * delta;
},
```

العلاقة الرياضية التي نستخدمها هنا بسيطة للغاية.

```text
المسافة = السرعة × الزمن
```

يمثل المتغير `speed` المسافة التي نرغب في قطعها في الثانية الواحدة، بينما يمثل `delta` مدة خطوة التحديث بالثواني.

### الخطوة الزمنية الثابتة في Tutisella!

تستخدم Tutisella! في حلقة اللعبة نهج **Fixed Timestep**، أي الخطوة الزمنية الثابتة.

في الإعداد الافتراضي يتم استهداف 120 تحديثًا منطقيًا في الثانية.

```text
delta = 1 / 120

delta ≈ 0.008333 ثانية
```

يمكن تنفيذ أكثر من عملية `update` واحدة في إطار عرض واحد.

```text
عرض 60 FPS
120 تحديثًا/ثانية

الإطار 1 → Update → Update → Draw
الإطار 2 → Update → Update → Draw
الإطار 3 → Update → Update → Draw
```

يمثل هذا التوضيح ظروف التوقيت المثالية. ويعتمد عدد التحديثات الفعلي على توقيت المتصفح وأداء النظام.

تقيّد Tutisella! المدة المعالجة وعدد التحديثات في الإطار الواحد لمنع تشغيل التحديثات المتراكمة بشكل غير منضبط عند حدوث تأخيرات طويلة.

تتم جدولة إطارات العرض عبر آلية `requestAnimationFrame()` الخاصة بالمتصفح.

[استعراض الكود المصدري | خوارزمية الخطوة الزمنية الثابتة](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L255-L283)

[MDN | requestAnimationFrame](https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame)

## 6. فئة GameLoop

المعامل `game` الذي نستخدمه في دالتي `update` و`draw` هو كائن من نوع `GameLoop`.

```dart
update: (GameLoop game, double delta) {
  // ...
},
```

يمكننا من خلال هذا الكائن الوصول إلى حالة تشغيل اللعبة، ومعلومات الزمن، ومدخلات المستخدم.

| الخاصية | النوع | الوصف |
|---|---|---|
| `canvas` | `GameCanvas` | سطح الرسم الخاص باللعبة. |
| `isRunning` | `bool` | حالة تشغيل حلقة اللعبة. |
| `fps` | `double` | تقدير منعم لمعدل سرعة العرض. |
| `elapsed` | `double` | إجمالي الوقت المنقضي في المحاكاة. |
| `delta` | `double` | الوقت المنقضي بين إطاري العرض الأخيرين. |
| `pointerX` | `double` | الإحداثي الأفقي للمؤشر. |
| `pointerY` | `double` | الإحداثي العمودي للمؤشر. |
| `pointerDown` | `bool` | حالة الضغط على المؤشر. |
| `keyDown()` | `bool` | ما إذا كان المفتاح المحدد مضغوطًا أم لا. |

على سبيل المثال يمكننا طباعة معلومات FPS والوقت على الشاشة.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.text(
    'FPS: ${game.fps.toStringAsFixed(0)}',
    20,
    30,
  );

  canvas.text(
    'الوقت: ${game.elapsed.toStringAsFixed(1)}',
    20,
    60,
  );
},
```

> يمثل `delta` المُمرَّر إلى دالة `update` و`game.delta` قيمتين مختلفتين. يجب عليك استخدام الخطوة الزمنية الثابتة المُمرَّرة إلى دالة `update` في حسابات الحركة والفيزياء.

[استعراض الكود المصدري | GameLoop وGameCanvas](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart)

## 7. الرسم باستخدام GameCanvas

تُعد `GameCanvas` الفئة المسؤولة عن تنفيذ عمليات الرسم ثنائية الأبعاد في Tutisella!.

```dart
final canvas = game.canvas;
```

### مسح الخلفية

```dart
canvas.clear('#171717');
```

يمكنك أيضًا مسح السطح دون تمرير أي لون.

```dart
canvas.clear();
```

### رسم مستطيل

```dart
canvas.rectangle(
  100,
  150,
  200,
  80,
  color: '#2196F3',
);
```

تمثل المعاملات بالترتيب `x` و`y` والعرض والارتفاع.

في رسم المستطيل تشير الإحداثيات إلى الزاوية العلوية اليسرى.

### رسم دائرة

```dart
canvas.circle(
  400,
  300,
  50,
  color: '#FF9800',
);
```

تمثل المعاملات بالترتيب إحداثيات المركز ونصف القطر.

### رسم خط

```dart
canvas.line(
  100,
  100,
  500,
  300,
  color: '#FFFFFF',
  width: 4,
);
```

تحدد القيمتان الأوليان نقطة البداية، وتحدد القيمتان الأخريان نقطة النهاية.

### رسم نص

```dart
canvas.text(
  'النقاط: 150',
  20,
  40,
  color: '#FFFFFF',
  font: 'bold 24px Arial',
);
```

### قراءة أبعاد سطح الرسم

```dart
final width = canvas.width;
final height = canvas.height;
```

وبذلك يمكنك وضع رسوماتك دون الاعتماد على دقة شاشة محددة.

```dart
canvas.circle(
  canvas.width / 2,
  canvas.height / 2,
  30,
  color: '#40E0D0',
);
```

### عمليات التحويل

تدعم GameCanvas دوال التحويل التالية أيضًا.

| الدالة | المهمة |
|---|---|
| `save()` | تحفظ حالة الرسم الحالية. |
| `restore()` | تستعيد حالة الرسم المحفوظة. |
| `translate(x, y)` | تنقل نقطة أصل نظام الإحداثيات. |
| `rotate(radians)` | تدير نظام الإحداثيات بوحدة الراديان. |
| `scale(x, y)` | تغير مقياس نظام الإحداثيات. |
| `opacity(value)` | تحدد شفافية الرسومات. |

على سبيل المثال، لننشئ مربعًا يدور باستمرار.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.save();

  canvas.translate(
    canvas.width / 2,
    canvas.height / 2,
  );

  canvas.rotate(game.elapsed);

  canvas.rectangle(
    -40,
    -40,
    80,
    80,
    color: '#40E0D0',
  );

  canvas.restore();
},
```

باستخدام `save()` و`restore()` منعنا عمليات التحويل من التأثير على الرسومات التي ستُنفذ لاحقًا.

## 8. عناصر التحكم عبر لوحة المفاتيح

يمكننا الاستفادة من دالة `keyDown()` لتحريك شخصية في اللعبة عبر لوحة المفاتيح.

```dart
double playerX = 400;
double playerY = 300;

const speed = 250.0;
```

لنغيّر موقع اللاعب داخل `update`.

```dart
update: (game, delta) {
  if (game.keyDown('ArrowLeft')) {
    playerX -= speed * delta;
  }

  if (game.keyDown('ArrowRight')) {
    playerX += speed * delta;
  }

  if (game.keyDown('ArrowUp')) {
    playerY -= speed * delta;
  }

  if (game.keyDown('ArrowDown')) {
    playerY += speed * delta;
  }
},
```

بعد ذلك لنرسم اللاعب.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.circle(
    playerX,
    playerY,
    20,
    color: '#40E0D0',
  );
},
```

تتبع Tutisella! مدخلات لوحة المفاتيح عبر قيم `KeyboardEvent.code` الخاصة بالمتصفح.

| المفتاح | الرمز المستخدم |
|---|---|
| A | `KeyA` |
| D | `KeyD` |
| W | `KeyW` |
| S | `KeyS` |
| مسافة | `Space` |
| Enter | `Enter` |
| Escape | `Escape` |
| سهم يسار | `ArrowLeft` |
| سهم يمين | `ArrowRight` |
| سهم أعلى | `ArrowUp` |
| سهم أسفل | `ArrowDown` |

ترتبط أحداث لوحة المفاتيح بسطح اللعبة. لذلك يجب أن يكون عنصر Canvas في حالة تركيز (Focus) حتى تتمكن من استخدام عناصر التحكم عبر لوحة المفاتيح.

يؤدي النقر على سطح اللعبة أو لمسه إلى منحه التركيز تلقائيًا.

إذا أردت، يمكنك أيضًا منح التركيز برمجيًا.

```dart
State('my-game').focus();
```

### إبقاء اللاعب داخل مساحة اللعبة

لمنع اللاعب من الخروج خارج الشاشة يمكننا استخدام دالة `clamp()` في Dart.

```dart
const radius = 20.0;

playerX = playerX.clamp(
  radius,
  game.canvas.width - radius,
).toDouble();

playerY = playerY.clamp(
  radius,
  game.canvas.height - radius,
).toDouble();
```

بهذه الطريقة يتم إبقاء اللاعب بالكامل ضمن حدود سطح اللعبة.

## 9. عناصر التحكم بالماوس وشاشة اللمس

تدير Tutisella! أجهزة التأشير مثل الماوس وشاشة اللمس والقلم عبر آلية Pointer Events.

```dart
update: (game, delta) {
  if (game.pointerDown) {
    playerX = game.pointerX;
    playerY = game.pointerY;
  }
},
```

في هذا المثال ينتقل اللاعب إلى الإحداثي المعني عندما يضغط المستخدم على زر الماوس أو يلمس الشاشة.

| الخاصية | الوصف |
|---|---|
| `pointerX` | الموقع الأفقي للمؤشر على سطح اللعبة |
| `pointerY` | الموقع العمودي للمؤشر على سطح اللعبة |
| `pointerDown` | ما إذا كان المؤشر مضغوطًا أم لا |

تحوّل Tutisella! إحداثيات المؤشر إلى دقة الرسم الفعلية لسطح Canvas.

على سبيل المثال، لنفترض أن سطح لعبة بعرض 800 بكسل يُعرض عبر CSS بعرض 400 بكسل.

عندما يلمس المستخدم المركز الأفقي للمساحة المعروضة، تصبح قيمة `pointerX` تقريبًا `400`.

وبذلك لا تحتاج إلى إجراء تحويل الإحداثيات بشكل منفصل في أحجام الشاشات المختلفة.

[استعراض الكود المصدري | إدارة لوحة المفاتيح والمؤشر](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/animation/game_web.dart#L167-L253)

## 10. نظام الفيزياء

تقدم Tutisella! نظام فيزياء قادرًا على إجراء حسابات الحركة والجاذبية والاحتكاك والارتداد والتصادم بين كائنات اللعبة ثنائية الأبعاد.

توجد في قلب هذا النظام فئتان أساسيتان.

- `PhysicsWorld`
- `PhysicsBody`

### PhysicsWorld

تمثل `PhysicsWorld` بيئة المحاكاة التي توجد فيها الكائنات الفيزيائية.

```dart
final world = PhysicsWorld(
  gravityX: 0,
  gravityY: 980,
  collisionIterations: 3,
);
```

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `gravityX` | `0` | تسارع الجاذبية الأفقي |
| `gravityY` | `980` | تسارع الجاذبية العمودي |
| `collisionIterations` | `3` | عدد تكرارات حل التصادم |
| `onCollision` | `null` | الدالة التي تُستدعى عند حدوث تصادم |

### PhysicsBody

تمثل `PhysicsBody` كائنًا يشارك في محاكاة الفيزياء.

لننشئ كائنًا مستطيلًا.

```dart
final player = PhysicsBody(
  id: 'player',
  x: 200,
  y: 100,
  width: 50,
  height: 80,
  mass: 1,
);
```

لإنشاء كائن دائري يمكننا استخدام المُنشئ `PhysicsBody.circle()`.

```dart
final ball = PhysicsBody.circle(
  id: 'ball',
  x: 400,
  y: 100,
  radius: 25,
  bounce: 0.8,
);
```

تمثل قيمتا `x` و`y` في الكائنات الفيزيائية مركز الكائن. هذا التفصيل مهم بشكل خاص عند رسم المستطيلات.

### خصائص الكائن الفيزيائي

| الخاصية | الوصف |
|---|---|
| `x`, `y` | إحداثيات مركز الكائن |
| `width`, `height` | أبعاد الكائن |
| `velocityX`, `velocityY` | السرعة الأفقية والعمودية |
| `accelerationX`, `accelerationY` | التسارع الأفقي والعمودي |
| `mass` | كتلة الكائن |
| `gravity` | المعامل الذي يحدد تأثير الجاذبية على الكائن |
| `bounce` | معامل الارتداد بعد التصادم |
| `friction` | معامل الاحتكاك أثناء التلامس |
| `drag` | مقاومة الحركة |
| `fixed` | يمنع تحريك الكائن عبر حسابات الفيزياء. |
| `solid` | يتحكم في تطبيق استجابة فيزيائية للتصادمات. |
| `speed` | مقدار السرعة اللحظية للكائن |
| `left`, `right` | الحدود الأفقية للكائن |
| `top`, `bottom` | الحدود العمودية للكائن |

### إضافة كائن إلى عالم الفيزياء

```dart
world.add(player);
world.add(ball);
```

لتنفيذ التحديثات الفيزيائية للكائنات يجب عليك استدعاء دالة `step()` في حلقة اللعبة.

```dart
update: (game, delta) {
  world.step(delta);
},
```

لعرض الكائنات الفيزيائية يمكننا الاستفادة من دالة `GameCanvas.body()`.

```dart
draw: (game) {
  final canvas = game.canvas;

  canvas.clear('#171717');

  canvas.body(
    player,
    color: '#2196F3',
  );

  canvas.body(
    ball,
    color: '#FF9800',
  );
},
```

يحسب نظام الفيزياء مواقع الكائنات. أما دالة الرسم فهي التي تحدد الألوان والكيفية التي تُعرض بها هذه الكائنات.

## 11. الجاذبية والتصادم

لننشئ محاكاة فيزيائية بسيطة.

هدفنا هو إنشاء كرة تسقط إلى الأسفل بتأثير الجاذبية وترتد عندما تصطدم بالأرضية.

```dart
void startSimulation() {
  final world = PhysicsWorld(
    gravityY: 980,
  );

  final ball = PhysicsBody.circle(
    x: 400,
    y: 100,
    radius: 30,
    bounce: 0.85,
    velocityX: 150,
  );

  world.add(ball);

  world.addBounds(
    width: 800,
    height: 600,
    bounce: 1,
  );

  startGame(
    'my-game',

    update: (game, delta) {
      world.step(delta);
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#171717');

      canvas.body(
        ball,
        color: '#FF9800',
      );
    },
  );
}
```

يمكننا استدعاء هذه الدالة عند بدء الصفحة.

```dart
Page(
  path: '/',
  pageStarted: startSimulation,
  builder: (data) => [
    Block.gameSurface(
      id: 'my-game',
      width: 800,
      height: 600,
    ),
  ],
)
```

تضيف الدالة `addBounds()` أربعة كائنات حدود ثابتة حول عالم الفيزياء.

```text
┌──────────────────────────┐
│                          │
│          ●               │
│          ↓               │
│          ↓               │
│                          │
│                          │
└──────────────────────────┘
```

عندما تصل الكرة إلى الأرضية يكتشف نظام الفيزياء التصادم ويحدّث سرعتها وفقًا لمعامل الارتداد.

### الاستماع إلى التصادمات

```dart
final world = PhysicsWorld(
  onCollision: (collision) {
    print(collision.first.id);
    print(collision.second.id);
  },
);
```

يحمل الكائن `PhysicsCollision` المعلومات التالية.

| الخاصية | الوصف |
|---|---|
| `first` | الكائن الأول المشارك في التصادم |
| `second` | الكائن الثاني المشارك في التصادم |
| `normalX` | المركّبة الأفقية للعمودي على سطح التلامس |
| `normalY` | المركّبة العمودية للعمودي على سطح التلامس |
| `depth` | مقدار تداخل الكائنين مع بعضهما |

يدعم نظام الفيزياء في Tutisella! مطابقة الأشكال التالية.

- مستطيل - مستطيل
- دائرة - دائرة
- دائرة - مستطيل

يعمل نظام الفيزياء الحالي مع المستطيلات المحاذية للمحاور. ولا يحسب التصادمات الفيزيائية للمضلعات المدوّرة.

### الفرق بين Solid وFixed

```dart
final platform = PhysicsBody(
  x: 400,
  y: 550,
  width: 300,
  height: 30,
  fixed: true,
);
```

يتيح لنا `fixed: true` إنشاء منصة لا تتحرك نتيجة القوى الفيزيائية.

```dart
final coin = PhysicsBody.circle(
  x: 300,
  y: 200,
  radius: 15,
  gravity: 0,
  solid: false,
);
```

عند استخدام `solid: false` يمكن اكتشاف التلامس، لكن يُمنع تباعد الكائنين عن بعضهما فيزيائيًا.

تُعد هذه الخاصية مفيدة لإنشاء العناصر القابلة للجمع، ونقاط التحقق، ومناطق التفعيل.

> قد تُصدر الكائنات التي تستمر في ملامسة بعضها إشعارات تصادم في أكثر من خطوة فيزيائية. يجب عليك منع احتساب الكائن نفسه مرارًا وتكرارًا في عمليات تسجيل النقاط.

[استعراض الكود المصدري | نظام الفيزياء](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart)

[MDN | اكتشاف التصادم ثنائي الأبعاد](https://developer.mozilla.org/en-US/docs/Games/Techniques/2D_collision_detection)

## 12. التحكم في الكائنات الفيزيائية

توفر الفئة `PhysicsBody` دوال متنوعة لإدارة الكائنات برمجيًا.

### تغيير موقع الكائن

```dart
player.moveTo(400, 300);
```

### منح الكائن سرعة

```dart
player.setVelocity(200, 0);
```

### الإضافة إلى السرعة الحالية

```dart
player.push(0, -350);
```

تُحدث هذه العملية تغيرًا مفاجئًا في السرعة نحو الأعلى. يمكن استخدامها مثلًا في قفز الشخصية.

### تطبيق قوة

```dart
player.applyForce(500, 0);
```

تحوّل `applyForce()` القوة المطبقة إلى تسارع وفقًا لكتلة الكائن.

```text
التسارع = القوة / الكتلة
```

يُصفّر نظام الفيزياء قيم التسارع المتراكمة بعد كل عملية `step()`. إذا كنت تريد تطبيق قوة مستمرة، يجب عليك تكرار العملية المعنية داخل `update`.

### إيقاف الكائن

```dart
player.stop();
```

تُصفّر هذه العملية السرعات والتسارعات الحالية. وإذا كانت الجاذبية مفعّلة، فقد يتحرك الكائن مجددًا في الخطوة الفيزيائية التالية.

### العثور على الكائن عند نقطة محددة

```dart
final selected = world.bodyAt(
  game.pointerX,
  game.pointerY,
);
```

يمكنك أيضًا التحقق مما إذا كان كائن يحتوي على إحداثي معين أم لا.

```dart
if (player.contains(game.pointerX, game.pointerY)) {
  print('المؤشر فوق اللاعب.');
}
```

## 13. تأثيرات الجسيمات باستخدام ParticleEmitter

تُستخدم أنظمة الجسيمات في الألعاب لإنشاء التأثيرات البصرية مثل الانفجارات والشرارات والقصاصات الورقية وما شابهها.

توفر Tutisella! لهذا الغرض الفئة `ParticleEmitter`.

```dart
final particles = ParticleEmitter(
  capacity: 1000,
);
```

يحدد `capacity` الحد الأقصى لعدد الجسيمات التي يمكن أن تكون نشطة في الوقت نفسه.

### إنشاء الجسيمات

```dart
particles.emit(
  x: 400,
  y: 300,
  count: 50,
  speed: 200,
  spread: 360,
  gravity: 100,
  lifetime: 1.5,
  size: 5,
  colors: [
    '#FF9800',
    '#FFEB3B',
    '#FFFFFF',
  ],
);
```

| المعامل | الوصف |
|---|---|
| `x`, `y` | موقع البداية للجسيمات |
| `count` | عدد الجسيمات التي سيتم إنشاؤها |
| `speed` | الحد الأعلى للسرعة الابتدائية |
| `direction` | اتجاه الانتشار بالدرجات |
| `spread` | زاوية الانتشار بالدرجات |
| `gravity` | التسارع العمودي |
| `lifetime` | الحد الأعلى لعمر الجسيم بالثواني |
| `size` | الحد الأعلى لحجم الجسيم |
| `colors` | الألوان التي يمكن استخدامها |

لتتمكن الجسيمات من الحركة يجب استدعاء الدالة `update`، ولتُعرض يجب استدعاء الدالة `draw`.

```dart
startGame(
  'my-game',

  update: (game, delta) {
    particles.update(delta);
  },

  draw: (game) {
    game.canvas.clear('#171717');

    particles.draw(game.canvas);
  },
);
```

### تأثير انفجار جاهز

```dart
particles.explosion(
  400,
  300,
  count: 100,
);
```

### تأثير قصاصات ورقية جاهز

```dart
particles.confetti(
  400,
  300,
  count: 80,
);
```

### مسح الجسيمات

```dart
particles.clear();
```

تحتفظ Tutisella! بالجسيمات التي انتهت مدة حياتها في مجمّع كائنات لإعادة استخدامها لاحقًا.

يُسمى هذا النهج **Object Pooling** ويساعد على تقليل تكلفة الذاكرة الناتجة عن إنشاء كائنات جديدة باستمرار.

[استعراض الكود المصدري | ParticleEmitter](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart)

## 14. إيقاف اللعبة مؤقتًا وإدارتها

يمكنك الوصول إلى حلقة لعبة تم بدؤها مسبقًا عبر الدالة `getGame()`.

```dart
final game = getGame('my-game');
```

إذا لم يتم العثور على لعبة بالمعرّف المطلوب، تُرجع الدالة القيمة `null`.

### الإيقاف المؤقت

```dart
game?.pause();
```

### الاستئناف

```dart
game?.resume();
```

### الإيقاف التام

```dart
game?.stop();
```

وبديلًا عن ذلك يمكنك الإيقاف عبر معرّف اللعبة أيضًا.

```dart
stopGame('my-game');
```

### إيقاف جميع الألعاب

```dart
stopAllGames();
```

يمكن استئناف اللعبة المتوقفة مؤقتًا عبر `pause()` باستخدام `resume()`. أما `stop()` فتنهي حلقة اللعبة وتزيل مستمعي الأحداث المرتبطين بها. ولإعادة تشغيل لعبة تم إيقافها يجب استدعاء `startGame()`.

يمكننا ربط هذه العمليات بمكونات Block العادية.

```dart
Block.button(
  text: 'إيقاف مؤقت',
  onClick: (_) {
    getGame('my-game')?.pause();
  },
)
```

```dart
Block.button(
  text: 'استئناف',
  onClick: (_) {
    getGame('my-game')?.resume();

    State('my-game').focus();
  },
)
```

توقف Tutisella! الحلقة السابقة عند بدء لعبة جديدة بالمعرّف نفسه.

كما تنظّف تلقائيًا حلقات الألعاب الحالية عند التنقل بين الصفحات داخل التطبيق.

## 15. مثال عملي: صيد الضوء

لنطوّر لعبة صغيرة باستخدام الميزات التي تعلمناها حتى الآن.

ستكون قواعد لعبتنا كما يلي.

- يتحكم اللاعب بالمنصة الموجودة أسفل الشاشة.
- يحاول التقاط كرات الضوء الساقطة من الأعلى.
- تمنح كل كرة يتم التقاطها نقطة واحدة.
- تفقد روحًا واحدة عن كل كرة تفوتها.
- كلما زادت النقاط زادت السرعة الابتدائية للكرات.
- يمتلك اللاعب ثلاث أرواح.
- يُنشأ تأثير جسيمات عند كل التقاط ناجح.

يمكنك استخدام الكود التالي مباشرةً داخل `app.dart`.

```dart
import 'dart:math';

import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',

    pageStarted: startRound,

    builder: (_) => [
      Block.h1('صيد الضوء'),

      Block.p(
        'تحرك بمفاتيح الأسهم أو اسحب '
        'بإصبعك على الشاشة.',
      ),

      Block.gameSurface(
        id: 'arena',
        width: 640,
        height: 360,
      ),

      Block.button(
        text: 'إعادة تعيين',
        onClick: (_) => startRound(),
      ),
    ],
  ),
];

void startRound() {
  final random = Random();

  final sparks = ParticleEmitter(
    capacity: 100,
  );

  var score = 0;
  var lives = 3;
  var started = false;

  final paddle = PhysicsBody(
    x: 320,
    y: 326,
    width: 100,
    height: 16,
    fixed: true,
  );

  final light = PhysicsBody.circle(
    x: 320,
    y: 56,
    radius: 12,
    velocityY: 60,
    solid: false,
  );

  void drop() {
    light.moveTo(
      16 + random.nextDouble() * 608,
      56,
    );

    light.velocityY = 60.0 + min(score, 10) * 8;
  }

  final world = PhysicsWorld(
    gravityY: 160,

    onCollision: (_) {
      score++;

      sparks.emit(
        x: light.x,
        y: light.y,
        count: 16,
        direction: -90,
        spread: 140,
        lifetime: 0.4,
        colors: const [
          '#FFD166',
          '#FFFFFF',
        ],
      );

      drop();
    },
  )
    ..add(paddle)
    ..add(light);

  startGame(
    'arena',

    update: (game, dt) {
      if (lives == 0) return;

      if (!started) {
        started =
            game.pointerDown || game.keyDown('Space');

        return;
      }

      if (game.keyDown('ArrowLeft')) {
        paddle.x -= 520 * dt;
      }

      if (game.keyDown('ArrowRight')) {
        paddle.x += 520 * dt;
      }

      if (game.pointerDown) {
        paddle.x = game.pointerX;
      }

      paddle.x = paddle.x
          .clamp(50.0, 590.0)
          .toDouble();

      world.step(dt);

      sparks.update(dt);

      if (light.top > game.canvas.height) {
        lives--;

        drop();
      }
    },

    draw: (game) {
      final canvas = game.canvas;

      canvas.clear('#101A32');

      canvas.text(
        'النقاط: $score',
        20,
        28,
      );

      canvas.text(
        'الأرواح: $lives',
        550,
        28,
      );

      if (lives == 0) {
        canvas.text(
          'انتهت اللعبة! النقاط: $score',
          215,
          180,
          font: '22px sans-serif',
        );

        game.pause();

        return;
      }

      if (!started) {
        canvas.text(
          'المس الشاشة أو اضغط على مفتاح المسافة للبدء.',
          150,
          180,
        );
      }

      canvas.body(
        paddle,
        color: '#54E4CF',
      );

      canvas.circle(
        light.x,
        light.y,
        19,
        color: '#FFD16633',
      );

      canvas.body(
        light,
        color: '#FFD166',
      );

      sparks.draw(canvas);
    },
  );
}
```

### مبدأ عمل اللعبة

تم تعريف المنصة التي يتحكم بها اللاعب على أنها `fixed: true`.

```dart
final paddle = PhysicsBody(
  x: 320,
  y: 326,
  width: 100,
  height: 16,
  fixed: true,
);
```

وبذلك لا تتأثر المنصة بالجاذبية. ونقوم بتغيير موقعها بأنفسنا وفقًا لمدخلات لوحة المفاتيح والمؤشر.

أما في كرة الضوء فقد استُخدمت الخاصية `solid: false`.

```dart
solid: false,
```

تتيح لنا هذه الخاصية اكتشاف تلامس الكرة مع المنصة مع منع حدوث ارتداد فيزيائي.

ونظرًا لوجود كائنين فقط في عالم الفيزياء، فإن كل تصادم يحدث يعني التقاطًا ناجحًا.

```dart
onCollision: (_) {
  score++;

  drop();
},
```

ننقل الكرة إلى موقع بداية جديد باستخدام الدالة `drop()`.

```dart
light.moveTo(
  16 + random.nextDouble() * 608,
  56,
);
```

وكلما كسب اللاعب نقاطًا، نزيد السرعة الابتدائية للكرة.

```dart
light.velocityY = 60.0 + min(score, 10) * 8;
```

ونتيجةً لهذا الحساب نحصل على قيم السرعة التالية.

| النقاط | السرعة الابتدائية |
|---|---|
| 0 | 60 |
| 1 | 68 |
| 5 | 100 |
| 10 | 140 |
| 20 | 140 |

تقيد الدالة `min()` زيادة السرعة. وبذلك نمنع تسارع اللعبة إلى درجة يصعب التحكم فيها في المراحل المتقدمة.

وأخيرًا، عندما تتجاوز الكرة بالكامل أسفل مساحة اللعبة، ننقص أرواح اللاعب.

```dart
if (light.top > game.canvas.height) {
  lives--;

  drop();
}
```

عندما يصل عدد الأرواح إلى الصفر، يُرسم نص نهاية اللعبة وتُوقف حلقة اللعبة مؤقتًا.

يعيد زر إعادة التعيين استدعاء الدالة `startRound()` لإنشاء حالة لعبة جديدة.

## 16. الأداء أثناء تطوير الألعاب

في الألعاب ذات الزمن الحقيقي قد يتم تنفيذ مئات الحسابات وعمليات الرسم خلال ثانية واحدة.

لذلك فإن بعض العمليات التي تكون تكلفتها ضئيلة في تطبيقات الويب العادية قد تسبب مشكلات أداء كبيرة داخل حلقة اللعبة.

### تجنب إنشاء كائنات جديدة في كل إطار

ينشئ الاستخدام التالي كائنًا جديدًا في كل خطوة تحديث.

```dart
update: (game, delta) {
  final player = PhysicsBody(
    x: 100,
    y: 100,
  );
},
```

من الأنسب إنشاء الكائن خارج حلقة اللعبة وتحديث قيمه الحالية.

```dart
final player = PhysicsBody(
  x: 100,
  y: 100,
);

startGame(
  'my-game',

  update: (game, delta) {
    player.x += 100 * delta;
  },

  draw: (game) {
    game.canvas.clear('#171717');
    game.canvas.body(player);
  },
);
```

### لا تستدعِ setState في كل إطار

```dart
update: (game, delta) {
  setState();
},
```

قد يؤدي هذا الاستخدام إلى إعادة تقييم الصفحة بأكملها دون داعٍ.

يجب عليك رسم الكائنات التي تتغير باستمرار داخل اللعبة عبر `GameCanvas`.

أما المعلومات الموجودة في مكونات Block العادية، مثل النقاط أو المخزون، فيمكنك تحديثها فقط عندما تتغير قيمها.

### قيّد حسابات الفيزياء

كلما زاد عدد الكائنات المضافة إلى عالم الفيزياء، قد تزداد تكلفة حسابات التصادم أيضًا.

عند تحديد المرشحين للتصادم، ترتب Tutisella! الكائنات حسب حدودها الأفقية وتستبعد في مرحلة مبكرة بعض أزواج الكائنات التي يستحيل تصادمها مع بعضها.

ومع ذلك، من المهم إزالة الكائنات التي لم تعد مستخدمة من عالم الفيزياء.

```dart
world.remove(enemy);
```

لإزالة جميع الكائنات يمكنك استخدام الدالة التالية.

```dart
world.clear();
```

### حدد معدل التحديث وفقًا لحاجتك

```dart
startGame(
  'my-game',
  updatesPerSecond: 60,
  maxStepsPerFrame: 5,

  update: (game, delta) {
    world.step(delta);
  },

  draw: (game) {
    // الرسومات
  },
);
```

قد يؤدي رفع معدل التحديث إلى تحسين محاكاة الفيزياء للكائنات سريعة الحركة. وفي المقابل تزداد تكلفة المعالج.

يعامل التنفيذ الحالي لـ `PhysicsWorld.step()` في Tutisella! الخطوة الفيزيائية الواحدة بحد أقصى قدره `1 / 30` ثانية. يجب عليك مراعاة هذا الحد عند تحديد معدل التحديث في الألعاب المعتمدة على الفيزياء.

### مشاركة حالة اللعبة مع الخادم

إذا كنت تطور لعبة عبر الإنترنت أو لوحة متصدرين، فتذكر أن النقاط المرسلة من العميل يمكن تعديلها من قبل المستخدم.

```dart
await Client.send(
  '/api/game/score',
  {
    'score': score,
  },
);
```

يرسل هذا الطلب إلى الخادم النقاط التي أبلغ عنها العميل فقط. ولا يثبت أن النقاط قد تم الحصول عليها فعلًا وفقًا لقواعد اللعبة.

في الألعاب التنافسية يجب عليك إنشاء آليات إضافية على جانب الخادم للتحقق بشكل موثوق من قواعد اللعبة الحرجة والنقاط والمكافآت.

## 17. الأكواد المصدرية

يوجد نظام الألعاب في Tutisella! بشكل رئيسي في المجلد `lib/src/utils/animation/`.

| ملف المصدر | المسؤولية |
|---|---|
| [game_surface.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart) | إنشاء عنصر HTML Canvas |
| [game_types.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_types.dart) | أنواع GameLoop وGameCanvas والأحداث |
| [game_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_web.dart) | حلقة اللعبة والرسم ومدخلات المستخدم |
| [physics.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/physics.dart) | محاكاة الفيزياء وحسابات التصادم |
| [particles.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/particles.dart) | نظام الجسيمات ومجمّع الكائنات |
| [animation_server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animation_server.dart) | نظائر الألعاب والرسوم المتحركة في بيئة الخادم |

## الخلاصة

عند تطوير لعبة باستخدام Tutisella! يمكنك اتباع نسق العمل التالي بشكل أساسي.

1. أنشئ سطح لعبة باستخدام `Block.gameSurface()`.
2. جهّز كائنات اللعبة داخل `pageStarted`.
3. ابدأ حلقة اللعبة باستخدام `startGame()`.
4. قيّم مدخلات المستخدم ومنطق اللعبة داخل `update`.
5. إذا كنت تستخدم الفيزياء، قدّم المحاكاة عبر `PhysicsWorld.step()`.
6. ارسم عالم اللعبة عبر `GameCanvas` داخل `draw`.
7. أنشئ تأثيرات بصرية باستخدام `ParticleEmitter` عند الحاجة.
8. أدِر حلقة اللعبة عبر دوال `pause()` و`resume()` و`stop()`.

باستخدام هذه الآليات يمكنك تطوير ألعاب المنصات، وألعاب ردود الفعل، والألغاز المعتمدة على الفيزياء، والمحاكاة التعليمية، ومختلف ألعاب المتصفح ثنائية الأبعاد.