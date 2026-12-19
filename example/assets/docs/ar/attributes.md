# Attributes والأحداث

يمكننا إدارة مظهر المكوّنات الموجودة في صفحة الويب باستخدام الفئة `Decoration`. لكننا نحتاج أيضاً إلى تحديد كيفية تفاعل المكوّن مع المستخدم، وما سمات HTML التي يمتلكها، وما الإجراءات التي سينفذها في حالات معيّنة.

على سبيل المثال، قد نرغب في تنفيذ إجراء عند النقر على زر، أو قراءة القيمة المكتوبة في حقل نصي، أو اكتشاف مرور مؤشر الفأرة فوق مكوّن ما.

داخل Tutisella! يمكننا تنفيذ هذه العمليات من خلال الفئة `Attributes` ودوال الأحداث.

## 1. ما هي Attributes؟

تُسمّى الخصائص التي تضيف معلومات وسلوكيات إضافية إلى عنصر ما داخل HTML بـ **attribute**، ومقابلها بالعربية **السمة**.

دعنا نستعرض كود HTML التالي.

```html
<input
  type="text"
  placeholder="اسم الكتاب"
  required
  maxlength="100"
>
```

في هذا المثال، تم تعريف أربع سمات مختلفة لعنصر `input`.

| السمة | وظيفتها |
|---|---|
| `type` | يحدد نوع حقل الإدخال. |
| `placeholder` | يحدد النص التوضيحي الذي يظهر عندما يكون الحقل فارغاً. |
| `required` | يجعل تعبئة الحقل إلزامية. |
| `maxlength` | يقيّد الحد الأقصى لعدد الأحرف التي يمكن إدخالها. |

داخل Tutisella! يمكننا إنشاء البنية نفسها بالطريقة التالية.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('اسم الكتاب'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

يمثّل Tutisella! سمات HTML عبر فئات Dart. وبذلك يمكنك الاستفادة من ميزات الإكمال التلقائي وفحص الأنواع في بيئة التطوير.

> في الكود المصدري لـ Tutisella! تم تعريف اسم نوع بديل باسم `Attributes` للفئة `Attributes` أيضاً. يمكنك استخدام أي من اسمي الفئة. غير أن اسم المعامل الموجود على Block هو `attributes`.

```dart
typedef Attributes = Attributes;
```

[استعرض الكود المصدري | فئة Attributes](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. تعريف السمات

توجد داخل Tutisella! فئة Dart خاصة بالعديد من سمات HTML.

| سمة HTML | مقابلها في Tutisella! |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

على سبيل المثال، لنضف وصفاً إلى زر ونعطّل هذا الزر.

```dart
Block.button(
  text: 'حفظ',
  attributes: Attributes(
    title: HtmlTitle('حفظ التغييرات'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('حفظ'),
  ),
)
```

توفّر بعض السمات قيماً معرّفة مسبقاً.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

يمكنك تبسيط هذه التعبيرات باستخدام ميزة الكتابة المختصرة المعتمدة على السياق في Dart.

```dart
Block.button(
  text: 'حفظ',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

يجب أن تنتبه إلى ما إذا كانت السمة مدعومة من قِبل عنصر HTML المعني أم لا. فعلى سبيل المثال، تكون السمة `required` ذات معنى في حقل إدخال نصي، بينما لا تؤدي وظيفة في زر عادي.

### معاملات Block الجاهزة

تقدّم بعض دوال Block الجاهزة سمات HTML شائعة الاستخدام كمعاملات مباشرة.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'اسم المستخدم',
  maxLength: 30,
  isRequired: true,
)
```

في الخلفية عند استخدام هذه الطريقة، يتم أيضاً إنشاء السمات المعنية وتمريرها إلى كائن Block.

[استعرض الكود المصدري | آلية إنشاء Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[استعرض جميع سمات HTML](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. تعريف سمات مخصّصة باستخدام Raw

يمكنك استخدام المعامل `raw` لسمات HTML التي لا توجد لها فئة جاهزة أو التي ترغب في تعريفها مباشرة.

```dart
Block(
  tag: 'article',
  text: 'تشاليكوشو',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'roman',
      'data-price': 150,
    },
  ),
)
```

في مستند HTML المُنشأ، سيمتلك العنصر المعني بشكل أساسي السمات التالية.

```html
<article
  data-book-id="42"
  data-category="roman"
  data-price="150"
>
  تشاليكوشو
</article>
```

يقبل المعامل `raw` قيمة من النوع `Map<String, Object?>`.

أنواع القيم الأساسية المدعومة هي:

- `String`
- `num`
- `bool`
- `null`

إذا تم تعريف السمة نفسها باستخدام معامل محدّد النوع وداخل `raw` معاً، فإن القيمة الموجودة داخل `raw` تكون لها الأولوية عند إنشاء `Attributes.toMap()`.

### DataAttributes

تتيح لنا سمات `data-*` في HTML إرفاق معلومات إضافية خاصة بالتطبيق إلى عنصر ما.

يوفّر Tutisella! لهذا الغرض معاملاً خاصاً باسم `dataAttributes`.

```dart
Block(
  tag: 'article',
  text: 'تشاليكوشو',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

ينتج عن هذا التعريف سمات HTML التالية.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

تذكّر أن سمات `data-*` يمكن للمستخدم عرضها. لذلك يجب ألا تخزّن في هذه الحقول كلمات مرور أو مفاتيح API أو أي معلومات حساسة أخرى.

[MDN | خاصية dataset في HTML](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. فحص السمات واختبارها

توفّر الفئة `Attributes` دوال تتيح لك فحص السمات التي أنشأتها بصيغ بيانات مختلفة.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('اسم الكتاب'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

تحوّل السمات إلى مجموعة Dart.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

المخرجات:

```text
اسم الكتاب
true
true
```

بهذه الطريقة يمكنك التحقق مما إذا كانت سمة معيّنة قد تم تعريفها أم لا وما القيمة التي تحملها.

### toHTML()

تحوّل السمات إلى نص يمكن استخدامه داخل HTML.

```dart
print(attributes.toHTML());
```

المخرجات:

```html
placeholder="اسم الكتاب" required data-source="catalog"
```

### toJson()

تحوّل السمات إلى قيمة `String` بصيغة JSON.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "اسم الكتاب",
  "required": true,
  "data-source": "catalog"
}
```

لا يتم تضمين دوال الأحداث في هذه التحويلات. يدير Tutisella! الأحداث وسمات HTML في بنى منفصلة.

### copyWith()

يمكنك إنشاء كائن جديد عن طريق تعديل خصائص معيّنة من كائن `Attributes` حالي.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('اسم المؤلف'),
  required: HtmlRequired.no,
);
```

لا تؤدي هذه العملية إلى تعديل الكائن الأصلي `attributes`.

## 5. ما هي الأحداث؟

في تطبيقات الويب، تُسمّى الإجراءات المعيّنة التي ينفذها المستخدم أو المتصفح بـ **event**، ومقابلها بالعربية **الحدث**.

يمكن الإشارة إلى النقر على زر، أو الضغط على مفتاح في لوحة المفاتيح، أو تمرير الصفحة، أو إرسال نموذج كأمثلة على هذه الحالة.

داخل Tutisella! يمكننا الاستماع إلى الأحداث باستخدام دوال Dart.

دعنا نستعرض أبسط مثال عبر زر.

```dart
Block.button(
  text: 'انقر عليّ',
  onClick: (details) {
    print('تم النقر على الزر.');
  },
)
```

في كل مرة ينقر فيها المستخدم على الزر، يتم تنفيذ الدالة التي مررناها إلى المعامل `onClick`.

يمكننا تعريف السلوك نفسه عبر `Attributes` أيضاً.

```dart
Block.button(
  text: 'انقر عليّ',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('تم النقر على الزر.');
    }),
  ),
)
```

يتيح لنا تعريف الأحداث عبر `Attributes` إنشاء تفاعل حتى في دوال Block التي لا توفّر معامل الحدث المعني مباشرة.

على سبيل المثال، يمكننا اكتشاف النقر فوق فقرة نصية.

```dart
Block.p(
  'انقر على هذا النص.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('تم النقر على الفقرة.');
    }),
  ),
)
```

إذا كنت تصمّم مكوّناً لتنفيذ إجراء من المستخدم، فينبغي تفضيل عناصر HTML المناسبة لغرضها مثل `Block.button` من أجل إمكانية الوصول عبر لوحة المفاتيح.

## 6. الفئة EventDetails

تم تعريف النوع الأساسي لدوال الأحداث داخل Tutisella! بالطريقة التالية.

```dart
typedef EventCallback = void Function(EventDetails details);
```

عند وقوع حدث، يرسل Tutisella! كائن `EventDetails` إلى الدالة المعنية.

يتيح لنا هذا الكائن الوصول إلى بيانات متنوّعة مثل نوع الحدث، والعنصر الذي وقع عليه، وإحداثيات الفأرة، ومعلومات لوحة المفاتيح.

```dart
Block.button(
  id: 'save-button',
  text: 'حفظ',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

المخرجات المحتملة تكون على النحو التالي.

```text
click
save-button
425
280
```

### خصائص EventDetails الشائعة الاستخدام

| الخاصية | الوصف |
|---|---|
| `type` | نوع الحدث الذي وقع. |
| `id` | معرّف العنصر المرتبط به مستمع الحدث. |
| `target` | الهدف الذي بدأ منه الحدث. |
| `currentTarget` | الهدف المرتبط به مستمع الحدث. |
| `value` | القيمة الحالية لحقل الإدخال المستهدف. |
| `checked` | حالة تحديد العنصر المستهدف. |
| `key` | قيمة المفتاح المضغوط في لوحة المفاتيح. |
| `code` | رمز المفتاح الفيزيائي في لوحة المفاتيح. |
| `clientX` | الإحداثي الأفقي بالنسبة لمنطقة العرض. |
| `clientY` | الإحداثي العمودي بالنسبة لمنطقة العرض. |
| `pageX` | الإحداثي الأفقي بالنسبة للمستند. |
| `pageY` | الإحداثي العمودي بالنسبة للمستند. |
| `button` | زر الفأرة المعني. |
| `ctrlKey` | حالة الضغط على مفتاح Ctrl. |
| `shiftKey` | حالة الضغط على مفتاح Shift. |
| `altKey` | حالة الضغط على مفتاح Alt. |
| `timeStamp` | معلومة الوقت الذي وقع فيه الحدث. |

لا يوفّر كل حدث جميع الخصائص. فعلى سبيل المثال، قد لا يحتوي حدث لوحة المفاتيح على إحداثيات الفأرة. لهذا السبب تم تعريف العديد من الخصائص كقابلة للقيمة الفارغة (nullable).

[استعرض الكود المصدري | EventDetails و EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. الفرق بين Target و CurrentTarget

في بنى Block المتداخلة، من المهم فهم مفهومي `target` و `currentTarget` بشكل صحيح.

دعنا نستعرض المثال التالي.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'حفظ',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

في هذا المثال، يوجد عنصر `span` داخل زر.

```text
button (save-button)
└── span (save-text)
```

عندما ينقر المستخدم مباشرة على النص، يتم الحصول على المخرجات التالية.

```text
save-text
save-button
```

لأن الحدث بدأ في عنصر `span` ووصل إلى مستمع الحدث الموجود على العنصر الأب `button`.

| الخاصية | القيمة |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

يُسمّى انتشار الحدث من العنصر الذي بدأ فيه نحو عناصره العليا بـ **Event Bubbling**.

### قراءة خصائص العنصر المستهدف

`target` و `currentTarget` هما كائنان من النوع `EventTargetDetails`.

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

يمكنك أيضاً قراءة خصائص المتصفح التي لا يوجد لها مقابل جاهز باستخدام الدالة `get<T>()`.

```dart
final title = details.currentTarget.get<String>('title');
```

كما يمكن الوصول إلى سمات البيانات المخصّصة.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

يقرأ هذا التعبير قيمة السمة `data-book-id` الموجودة داخل HTML.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. أحداث الفأرة

تتيح لنا أحداث الفأرة تتبّع حركات المؤشر والإجراءات التي ينفذها المستخدم بأزرار الفأرة.

| الحدث | حالة الوقوع |
|---|---|
| `onClick` | عند النقر على العنصر |
| `onMouseEnter` | عند دخول الفأرة إلى نطاق العنصر |
| `onMouseLeave` | عند مغادرة الفأرة لنطاق العنصر |
| `onMouseMove` | عند تحرك الفأرة فوق العنصر |
| `onMouseDown` | عند الضغط على زر الفأرة |
| `onMouseUp` | عند إفلات زر الفأرة |
| `onMouseOver` | عند مجيء الفأرة فوق العنصر أو عناصره الفرعية |
| `onMouseOut` | عند مغادرة الفأرة لنطاق الهدف المعني |
| `onWheel` | عند تحريك عجلة الفأرة |

الآن لننشئ مثالاً يكتشف مرور مؤشر الفأرة فوق زر.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'تفاصيل الكتاب',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('اعرض تفاصيل الكتاب.');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

عندما يأتي المؤشر فوق الزر يظهر الوصف. وعندما يغادر الزر يتم إزالة الوصف.

هنا غيّرنا نص المكوّن الذي يحمل المعرّف `info` فقط باستخدام الفئة `State`.

### الفرق بين MouseEnter و MouseOver

يقع الحدث `mouseenter` عند الدخول إلى حدود العنصر ولا ينتشر نحو العناصر العليا.

أما الحدث `mouseover` فيمكنه الانتشار. وقد يؤدي الانتقال بين العناصر الفرعية إلى إعادة تشغيل المستمع الموجود على العنصر الأب.

إذا كنت تريد اكتشاف التمرير فوق بطاقة مكوّنة من مكوّنات متداخلة، فعادةً ما يكون استخدام `onMouseEnter` و `onMouseLeave` أكثر ملاءمة.

[MDN | مقارنة MouseEnter و MouseOver](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. أحداث لوحة المفاتيح

باستخدام أحداث لوحة المفاتيح، يمكنك التحقق من المفتاح الذي ضغط عليه المستخدم وما إذا كانت مفاتيح التعديل مضغوطة أم لا.

```dart
Block.inputText(
  id: 'search',
  placeholder: 'ابحث عن كتاب',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('الكتاب المطلوب البحث عنه: $query');
      }
    }),
  ),
)
```

عندما يضغط المستخدم على مفتاح Enter في حقل النص، يمكننا بدء عملية البحث.

كما يمكننا التحقق من استخدام أكثر من مفتاح معاً.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('تم بدء عملية الحفظ.');
  }
}),
```

في هذا المثال، عندما يضغط المستخدم على Ctrl + S يتم منع السلوك الافتراضي للحدث الواصل إلى المستمع وتنفيذ إجرائنا الخاص.

| الخاصية | وظيفتها |
|---|---|
| `onKeyDown` | يعمل عند الضغط على مفتاح. |
| `onKeyUp` | يعمل عند إفلات مفتاح. |
| `details.key` | يعطي القيمة التي ينتجها المفتاح. |
| `details.code` | يعطي رمز المفتاح الفيزيائي. |
| `details.repeat` | يشير إلى تكرار الحدث بسبب الاستمرار في الضغط على المفتاح. |

## 10. أحداث النماذج والإدخال

في التطبيقات التي نستقبل فيها بيانات من المستخدم، من أكثر الأحداث التي سنواجهها شيوعاً أحداث `onInput` و `onChange` و `onSubmit`.

### OnInput

يعمل عندما يغيّر المستخدم قيمة حقل الإدخال.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'اسم المستخدم',
  onInput: (details) {
    print(details.value);
  },
)
```

إذا كتب المستخدم الأحرف `D` و `a` و `r` و `t` على التوالي، فسيتم الحصول على المخرجات التالية.

```text
D
Da
Dar
Dart
```

يمكن استخدام هذا الحدث في البحث المباشر، وعداد الأحرف، وعمليات التحقق الفوري.

### OnChange

يعمل عندما يثبت المتصفح التغيير في حقل الإدخال. ويعتمد وقت وقوع الحدث على عنصر HTML المستخدم.

```dart
Block.inputText(
  placeholder: 'عنوان البريد الإلكتروني',
  onChange: (details) {
    print('القيمة الجديدة: ${details.value}');
  },
)
```

في حقول النص، يقع هذا الحدث عادةً عندما يفقد الحقل التركيز بعد أن يغيّر المستخدم القيمة.

### OnSubmit

يعمل عند إرسال نموذج.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('اسم المستخدم: $username');
  },
  contents: [
    Block.formLabel(
      'اسم المستخدم',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('إرسال'),
  ],
)
```

باستخدام `preventDefault()` منعنا سلوك إرسال النموذج الافتراضي في المتصفح. وبذلك يمكننا معالجة بيانات النموذج داخل كود Dart الخاص بنا.

## 11. التحكم في سلوكيات الأحداث

توفّر الفئة `EventDetails` ثلاث دوال مهمة للتحكم في السلوكيات الافتراضية للأحداث وطريقة انتشارها.

### preventDefault()

تمنع السلوك الافتراضي الذي سينفذه المتصفح لحدث قابل للإلغاء.

```dart
details.preventDefault();
```

على سبيل المثال، يمكن استخدامها لمنع الإرسال القياسي عبر HTTP لنموذج ما.

### stopPropagation()

توقف انتشار الحدث إلى العناصر الأخرى.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('تم النقر على المنطقة الخارجية.');
  },
  contents: [
    Block.button(
      text: 'حذف',
      onClick: (details) {
        details.stopPropagation();

        print('تم النقر على زر الحذف.');
      },
    ),
  ],
)
```

عندما ينقر المستخدم على زر الحذف، لا تظهر سوى الرسالة التالية.

```text
تم النقر على زر الحذف.
```

لو لم يُستخدم `stopPropagation()` لوصل حدث النقر أيضاً إلى المستمع الموجود على العنصر الأب.

### stopImmediatePropagation()

توقف انتشار الحدث وتمنع تشغيل مستمعي الأحداث الآخرين الموجودين على الهدف نفسه والذين لم يتم تشغيلهم بعد.

```dart
details.stopImmediatePropagation();
```

| الدالة | تمنع السلوك الافتراضي | توقف الانتشار |
|---|---|---|
| `preventDefault()` | نعم، إذا كان الحدث قابلاً للإلغاء | لا |
| `stopPropagation()` | لا | نعم |
| `stopImmediatePropagation()` | لا | نعم |

لمزيد من التفاصيل، يمكنك مراجعة وثائق المتصفح المعنية.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. تعديل السمات أثناء وقت التشغيل

بعد إنشاء Block، يمكنك الاستفادة من الفئة `State` لقراءة سماته أو تعديلها.

لنعرّف أولاً زراً.

```dart
Block.button(
  id: 'save-button',
  text: 'حفظ',
  disabled: true,
)
```

### قراءة السمات الحالية

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

يمكننا التحقق مما إذا كانت سمة معيّنة موجودة أم لا.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

داخل HTML، يدل وجود السمات المنطقية مثل `disabled` على أن الخاصية المعنية مفعّلة.

لذلك، عند التحقق من السمة `disabled` يكون من المناسب فحص ما إذا كانت السمة موجودة أم لا.

### تحديث السمات

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('يمكنك الحفظ الآن.'),
  ),
);
```

توجد أيضاً طريقة أقصر لتغيير حالة تفعيل الزر.

```dart
State('save-button').setEnabled(true);
```

### تحديث الأحداث

يمكنك تغيير مستمعي الأحداث الموجودين على Block أثناء وقت التشغيل.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('تم تنفيذ إجراء النقر الجديد.');
  },
  'mouseenter': (details) {
    print('الفأرة فوق الزر.');
  },
});
```

تستبدل `setEvents()` مجموعة الأحداث الحالية بمجموعة الأحداث الجديدة المُمرّرة.

لإزالة جميع مستمعي الأحداث، يمكنك إرسال مجموعة فارغة.

```dart
State('save-button').setEvents({});
```

تعمل دوال `State` المستخدمة في هذه العمليات مع العناصر الموجودة في المتصفح. ولذلك يجب أن يكون Block المعني قد تم إنشاؤه وأن يكون في حالة قابلة للوصول.

[استعرض الكود المصدري | عمليات State](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. مثال تطبيقي: زر المفضلة

الآن لنجمع الخصائص التي تعلّمناها معاً وننشئ واجهة نتمكن من خلالها من تبديل حالة المفضلة لكتاب ما.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('تشاليكوشو'),

      Block.button(
        id: 'favorite',
        text: 'المفضلة',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'انقر لتبديل حالة المفضلة.',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? 'تمت الإزالة من المفضلة.'
                  : 'تمت الإضافة إلى المفضلة.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'لم يتم التحديد بعد.',
        id: 'result',
      ),
    ],
  ),
];
```

لنستعرض الخطوات التي نفذناها في هذا التطبيق.

1. أرفقنا رقم كتاب بالزر باستخدام `dataAttributes`.
2. حددنا الحالة الابتدائية للزر باستخدام `ariaPressed`.
3. اكتشفنا مرور مؤشر الفأرة فوق الزر باستخدام `onMouseEnter`.
4. أزلنا النص التوضيحي باستخدام `onMouseLeave`.
5. التقطنا إجراء النقر من المستخدم باستخدام `onClick`.
6. قرأنا حالة المفضلة الحالية باستخدام `getAttributes()`.
7. غيّرنا حالة الزر باستخدام `setAttributes()`.
8. أبلغنا المستخدم بنتيجة العملية باستخدام `setText()`.

تُستخدم السمة `aria-pressed` لإبلاغ التقنيات المساعدة بحالة الأزرار القابلة للتبديل.

في هذا المثال، يتم الاحتفاظ بمعلومة المفضلة على الواجهة الحالية فقط. وإذا كنت تريد أن تكون المعلومة دائمة، فعليك استخدام نظام تخزين أو خدمة خادم.

[MDN | سمة aria-pressed](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. كيف تعمل الأحداث في الخلفية؟

قد تتساءل كيف يتم نقل دوال Dart التي نعرّفها داخل Tutisella! إلى مستند HTML.

دعنا نستعرض Block التالي.

```dart
Block.button(
  id: 'example',
  text: 'انقر',
  onClick: (details) {
    print('تم النقر.');
  },
)
```

عندما يحوّل الخادم هذا المكوّن إلى صيغة HTML، فإنه ينشئ مخرجات مشابهة لما يلي.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  انقر
</button>
```

يمكنك ملاحظة عدم وجود سمة `onclick` داخل HTML.

يحفظ Tutisella! دوال الأحداث في مجموعة منفصلة عن سمات HTML.

تعمل الخاصية `events` الموجودة في الفئة `Attributes` بشكل أساسي بالمنطق التالي.

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

عند تشغيل كود JavaScript في جانب العميل، يقيّم Tutisella! شجرة Block ليجد عناصر HTML المعنية ويربط مستمعي الأحداث عبر آلية `addEventListener()` في المتصفح.

يمكننا تبسيط هذه العملية وعرضها بالطريقة التالية.

```text
Attributes
    │
    ├── toMap()
    │     └── سمات HTML
    │
    └── events
          └── دوال أحداث Dart
                    │
                    ▼
            يتم تشغيل العميل
                    │
                    ▼
          يتم العثور على عنصر HTML
          بواسطة data-tutisella-id
                    │
                    ▼
            addEventListener()
                    │
                    ▼
             إجراء المستخدم
                    │
                    ▼
           يتم إنشاء EventDetails
                    │
                    ▼
           تعمل دالة Dart
```

عند إعادة تقييم الواجهة، يتحقق Tutisella! من ارتباطات الأحداث الحالية أيضاً. فيحدّث دوال المستمعين التي يستمر استخدامها ويزيل الارتباطات التي لم تعد مستخدمة.

تمنع هذه الآلية ربط الحدث نفسه أكثر من مرة دون داعٍ أثناء تحديثات الواجهة.

- [استعرض الكود المصدري | إنشاء سمات HTML](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [استعرض الكود المصدري | إنشاء مجموعة الأحداث](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [استعرض الكود المصدري | ربط الأحداث بعناصر HTML](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## الملخص

داخل Tutisella! تتم إدارة بنية المكوّن ومظهره وسماته وتفاعلات المستخدم عبر فئات مختلفة مترابطة فيما بينها.

| الفئة | المسؤولية |
|---|---|
| `Block` | بنية المكوّن ومحتواه |
| `Decoration` | خصائص CSS للمكوّن |
| `Attributes` | سمات HTML وتعريفات الأحداث |
| `EventDetails` | المعلومات الخاصة بالحدث الذي وقع |
| `EventTargetDetails` | خصائص الهدف المرتبط بالحدث |
| `State` | قراءة المكوّن وتحديثه أثناء وقت التشغيل |

باستخدام هذه البنى معاً، يمكنك تطوير مكوّنات تستجيب لتفاعلات المستخدم، وقادرة على تحديث حالتها بنفسها، وتستفيد من ميزات المتصفح.
