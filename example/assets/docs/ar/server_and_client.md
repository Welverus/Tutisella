# التواصل بين الخادم والعميل

عند تطوير التطبيقات باستخدام Tutisella!، نكتب شيفرات كل من الخادم والعميل بلغة البرمجة Dart. ولكن هذه الشيفرات تُشغّل في بيئات عمل مختلفة وبصلاحيات مختلفة.

يستطيع الخادم الاتصال بقاعدة البيانات، والوصول إلى نظام الملفات، واستخدام مفاتيح API الخاصة. أما العميل فيعمل داخل متصفح المستخدم وهو مسؤول عن إدارة واجهة المستخدم.

إن الفهم الصحيح للحدود الفاصلة بين هاتين البيئتين مهم جداً لتطوير تطبيق Tutisella! آمن وقابل للاستمرار.

في هذا القسم سنتعرف على كيفية ترجمة شيفرات العميل، وكيفية تواصل الخادم مع العميل، وكيفية حماية المعلومات الحساسة.

## 1. ما هما الخادم والعميل؟

تُسمى إحدى المعماريات الشائعة الاستخدام في تطبيقات الويب **Client-Server Architecture**، ويقابلها بالعربية **معمارية العميل والخادم**.

في هذه المعمارية يطلب العميل خدمةً ما، بينما يقيّم الخادم هذا الطلب وينشئ استجابة مناسبة له.

```text
┌─────────────────────┐
│       العميل        │
│                     │
│  واجهة المستخدم     │
│  أحداث المتصفح      │
│  إدارة DOM          │
└──────────┬──────────┘
           │
           │ طلب HTTP
           ▼
┌─────────────────────┐
│       الخادم        │
│                     │
│  قاعدة البيانات     │
│  التحقق من الصلاحيات│
│  منطق الأعمال       │
└──────────┬──────────┘
           │
           │ استجابة HTTP
           ▼
        العميل
```

يمكننا تصنيف مسؤوليات هاتين البيئتين داخل Tutisella! على النحو التالي.

| العملية | الخادم | العميل |
|---|---|---|
| إنشاء مستند HTML الأولي | نعم | لا |
| إعادة تقييم واجهة المستخدم | نعم | نعم |
| الاستماع إلى نقرات الأزرار | لا | نعم |
| الاتصال المباشر بقاعدة البيانات على الخادم | نعم | لا |
| حفظ مفاتيح API الخاصة | نعم | لا |
| إدارة سجل المتصفح | لا | نعم |
| الوصول إلى نظام ملفات الخادم | نعم | لا |
| التحقق من صلاحيات المستخدم | نعم | غير موثوق |
| الوصول إلى بيانات IndexedDB في المتصفح | لا | نعم |

**يجب أن تضع في اعتبارك دائماً أن الشيفرات التي تعمل على جانب العميل يمكن للمستخدم فحصها وتعديلها وتقليدها.**

## 2. معمارية عمل Tutisella!

عند إنشاء مشروع Tutisella!، صادفنا بنية الملفات التالية.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

هنا يتولى ملفا Dart مختلفان مهام أساسية.

### my_app.dart

هو نقطة الدخول الخاصة بالتطبيق على جانب الخادم.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

يُشغّل هذا الملف على Dart VM.

يمكن تنظيم اتصالات قاعدة البيانات وخدمات الخادم والإعدادات الخاصة وإدارة طلبات HTTP من خلال هذا الملف.

### app.dart

هو الملف الذي يحدد صفحات التطبيق وواجهة المستخدم.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('مرحباً بالعالم!'),
      Block.button(
        text: 'انقر',
        onClick: (details) {
          print('تم النقر على الزر.');
        },
      ),
    ],
  ),
];
```

هنا توجد تفصيلة بالغة الأهمية.

**يُستخدم الملف `app.dart` من قِبل كل من الخادم والعميل.**

يستخدم الخادم تعريفات الصفحات الموجودة في هذا الملف لإنشاء مستند HTML. أما العميل فيستخدم النسخة المترجمة إلى JavaScript من تعريفات الصفحات نفسها لإدارة تفاعلات الواجهة.

```text
                  app.dart
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
      Dart VM              JavaScript
          │                     │
          ▼                     ▼
    إنشاء HTML             إدارة DOM
    إنشاء الصفحات         إدارة الأحداث
    عمليات الخادم         تحديث الواجهة
```

لهذا السبب يجب أن يكون الملف `app.dart` والتبعيات الداخلة في ترجمة العميل الخاصة به مناسبة للعمل في بيئة المتصفح.

## 3. كيف تُترجم شيفرات العميل؟

لنفترض أننا شغّلنا تطبيق Tutisella! بالأمر التالي.

```bash
dart run bin/my_app.dart
```

تُستدعى الدالة `main()` ويُنفّذ التابع `Tutisella().init()`.

أثناء هذه العملية، يبدأ Tutisella! عملية الترجمة الخاصة به لإنشاء ملف JavaScript الذي سيُستخدم على جانب العميل.

تُنفّذ عمليات ترجمة العميل في Tutisella! بواسطة الدالة `compileClient()`.

### الخطوة 1 | العثور على ملف app.dart

يحدد Tutisella! أولاً المجلد الذي يوجد فيه ملف دخول التطبيق.

في الشيفرة المصدرية، تُنفّذ هذه العملية على النحو التالي.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

بعد ذلك يتحقق مما إذا كان الملف `app.dart` موجوداً أم لا.

في حال عدم العثور على هذا الملف، تتوقف عملية الترجمة.

هذا هو السبب في وجود الملف `app.dart` في المجلد نفسه مع ملف الدخول.

### الخطوة 2 | إنشاء ملف إدخال مؤقت

لكي تتم ترجمة شيفرات Dart إلى JavaScript، يلزم وجود نقطة دخول خاصة بالعميل.

ينشئ Tutisella! نقطة الدخول هذه تلقائياً.

المحتوى المبسط للملف المؤقت المنشأ هو كما يلي.

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

هنا لا يتم استيراد ملف دخول الخادم `my_app.dart`.

تُنفّذ ترجمة العميل عبر `app.dart` والتبعيات التي يحتاج إليها.

### الخطوة 3 | تدقيق التبعيات

يفحص Tutisella! تبعيات الملفات على جانب الخادم والعميل قبل بدء الترجمة.

ويحاول اكتشاف المكتبات غير المناسبة لبيئة العميل والملفات المشتركة غير المصرح بها.

سندرس هذه العملية بالتفصيل في العناوين القادمة.

### الخطوة 4 | إنشاء مخرجات JavaScript

عند اكتمال تدقيق التبعيات بنجاح، يتم تشغيل مترجم JavaScript الخاص بـ Dart SDK.

الأمر المكافئ المبسط للعملية التي ينفذها Tutisella! هو كما يلي.

```bash
dart compile js main.dart -o main.js
```

بعد اكتمال الترجمة، يتم التحقق من عدم تغير الملفات المصدرية أثناء الترجمة، وتُنقل المخرجات المعتمدة إلى الموقع التالي.

```text
build/
└── main.js
```

لا تحتاج إلى تنفيذ هذه الخطوات يدوياً. يدير Tutisella! العملية بأكملها تلقائياً.

[الاطلاع على الشيفرة المصدرية | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | عمليات الترجمة إلى JavaScript](https://dart.dev/tools/dart-compile)

## 4. ما هي الشيفرات التي تُرسل إلى المتصفح؟

لنفترض أن لدينا بنية المشروع التالية.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

ولنفترض أن ملف دخول الخادم لديه التبعيات التالية.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

أما الملف `app.dart` فيستخدم التبعيات التالية.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

في هذه الحالة ستكون علاقة التبعيات بشكل عام على النحو التالي.

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

يقيّم مترجم العميل التبعيات التي يمكن الوصول إليها عبر `app.dart` والمختارة للعميل.

| الملف | هل هو ضمن نطاق ترجمة العميل؟ |
|---|---|
| `my_app.dart` | لا |
| `server/database.dart` | لا |
| `server/authentication.dart` | لا |
| `server/configuration.dart` | لا |
| `app.dart` | نعم |
| `app/home_page.dart` | نعم |
| `app/profile_page.dart` | نعم |
| `app/components/profile_card.dart` | نعم |

يسري هذا الجدول على بنية التبعيات التي أنشأناها أعلاه.

وجود ملف داخل مجلد باسم `server` لا يوفر الأمان وحده. بل إن الجهة التي تستورد الملف هي العامل الحاسم.

على سبيل المثال، الاستخدام التالي خاطئ.

```dart
// app.dart

import 'server/database.dart';
```

وبالمثل، يمكن أن تتسبب التبعية غير المباشرة أيضاً في مشكلة.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

حتى وإن لم يستورد `app.dart` الملف `database.dart` مباشرةً، فإنه يتم الوصول إلى هذا الملف عبر سلسلة التبعيات.

## 5. DependencyCheck والتدقيق الأمني

يستخدم Tutisella! آلية تدقيق للتبعيات تُسمى `DependencyCheck` لتقليل خطر تضمين شيفرات خاصة بالخادم عن طريق الخطأ في ترجمة العميل.

تفحص هذه الآلية شيفرات Dart المصدرية عبر AST.

### ما هو AST؟

AST هو اختصار لعبارة **Abstract Syntax Tree**، ويمكن ترجمتها إلى العربية بشجرة البنية النحوية المجردة.

وهي تتيح تمثيل الشيفرة المصدرية المكتوبة بلغة برمجة بشكل هيكلي.

على سبيل المثال، لنتناول شيفرة Dart التالية.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

يمكن تصور تمثيل AST مبسط جداً لهذه الشيفرة على النحو التالي.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

يفحص Tutisella! أثناء تدقيق التبعيات توجيهات Dart التالية بشكل خاص.

- `import`
- `export`
- `part`
- الاستيرادات والتصديرات الشرطية

بعد هذا الفحص تُنشأ قوائم التبعيات الخاصة بالخادم والعميل.

```text
تبعيات الخادم
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── تبعية مشتركة
                   │
تبعيات العميل
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

يقارن Tutisella! قائمتي التبعيات مع مراعاة تبعيات إطار العمل المشتركة الخاصة به والملفات المسموح بها.

إذا تم اكتشاف تعارض غير مسموح به، يتم إلغاء عملية الترجمة.

كما يتم تدقيق مكتبات SDK التي لا يمكن استخدامها في العميل أيضاً.

على سبيل المثال، لا يمكن استخدام المكتبة التالية في شيفرات العميل لأنها تتيح الوصول إلى نظام ملفات الخادم وموارد نظام التشغيل.

```dart
import 'dart:io';
```

> تدقيق التبعيات هو آلية مساعدة من الناحية الأمنية. لا يمكنه أن يفهم تلقائياً أن متغيراً ما يحتوي على كلمة مرور أو مفتاح API. تقع مسؤولية حفظ البيانات الحساسة في البيئة الصحيحة على عاتق المطور.

[الاطلاع على الشيفرة المصدرية | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. استخدام شيفرة مشتركة عبر SharedFiles

في بعض الحالات قد نحتاج إلى نماذج البيانات نفسها أو دوال مساعدة مشتركة على جانب الخادم والعميل.

على سبيل المثال، لنتناول فئة Dart التالية التي تمثل كتاباً.

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

ولنفترض أننا حفظنا هذه الفئة في الموقع التالي.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

يمكننا السماح باستخدام هذا الملف الذي سنستعمله في كل من الخادم والعميل عبر `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

تُقيّم مسارات الملفات بالنسبة إلى المجلد الذي يوجد فيه ملف دخول الخادم.

### ما الملفات التي يمكن مشاركتها؟

| محتوى الملف | هل مشاركته مناسبة؟ |
|---|---|
| نماذج البيانات | نعم |
| الحسابات الرياضية | نعم |
| دوال تنسيق التاريخ | نعم |
| دوال التحقق العامة | نعم |
| القيم الثابتة العامة | نعم |
| بيانات الاتصال بقاعدة البيانات | لا |
| مفاتيح API الخاصة | لا |
| المفاتيح السرية المستخدمة للتشفير | لا |
| خدمات المصادقة الخاصة بالخادم | لا |

يسمح المعامل `sharedFiles` بالاستخدام المشترك للملف. ولا يخفي المعلومات الموجودة داخل الملف أو يشفرها.

عند مواجهة خطأ في التبعيات، يجب عليك فحص محتوى الملف وتبعياته قبل إضافته مباشرةً إلى قائمة `sharedFiles`.

## 7. كيف تعمل الحزمة نفسها في بيئتين مختلفتين؟

ربما لاحظت أننا نستخدم الحزمة التالية على جانبي الخادم والعميل.

```dart
import 'package:tutisella/tutisella.dart';
```

ولكن كيف تدير الحزمة نفسها الميزات في بيئتي عمل مختلفتين عن بعضهما البعض؟

يستفيد Tutisella! لهذا الغرض من ميزة **Conditional Exports** في Dart، أي التصديرات الشرطية.

على سبيل المثال، في الشيفرة المصدرية يتم تصدير فئة `Client` على النحو التالي.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

تُختار ملفات مختلفة وفقاً لبيئة الترجمة.

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
     الخادم                  المتصفح
        │                       │
client_server.dart       client_web.dart
```

على جانب المتصفح، ينفذ `Client.send()` طلب HTTP حقيقياً.

أما نظيره على جانب الخادم فيُعلم بأن هذا التابع لا يمكن استخدامه إلا في المتصفح ويعيد `null`.

ويُستخدم نهج مماثل في البنى التالية أيضاً.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- أنظمة المنتقيات
- أنظمة الرسوم المتحركة

بفضل هذه الآلية يمكن اختيار التطبيقات المناسبة لبيئات العمل المختلفة عبر واجهة Dart نفسها.

[الاطلاع على الشيفرة المصدرية | التصديرات الشرطية في Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | الاستيرادات والتصديرات الشرطية](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. ماذا يحدث عند طلب الصفحة الأول؟

لنفترض أن مستخدماً يزور موقعنا الإلكتروني للمرة الأولى.

```text
http://localhost:8884/profile
```

يرسل المتصفح طلب HTTP إلى العنوان المعني.

يقيّم الخادم الطلب، ويعثر على الصفحة المناسبة، ويشغّل الدالة `builder` لإنشاء مستند HTML.

تُسمى هذه الطريقة **Server-Side Rendering (SSR)**.

```text
المتصفح
    │
    │ GET /profile
    ▼
خادم Tutisella!
    │
    ├── handle()
    ├── مطابقة الصفحة
    ├── builder(data)
    ├── Block.toHTML()
    └── مستند HTML
            │
            ▼
         المتصفح
```

بعد أن يستلم المتصفح مستند HTML، يحمّل ملف JavaScript الموجود بداخله.

```html
<script defer src="/main.js"></script>
```

في التطبيق الفعلي يمكن إضافة معرّف البناء أيضاً إلى عنوان الملف.

عند تشغيل JavaScript، ينفذ Tutisella! عمليات التهيئة على جانب العميل.

1. يتحقق من تطابق معرّفات البناء بين مستند HTML ومخرجات JavaScript.
2. يقرأ بيانات الصفحة التي أرسلها الخادم.
3. يعيد تقييم بنية Block للصفحة الحالية.
4. يربط مستمعي الأحداث بعناصر HTML المعنية.
5. يبدأ نظام التنقل.
6. يشغّل الدالة `pageStarted` إن وجدت.

يُفسر جعل مستند HTML المنشأ على الخادم تفاعلياً على جانب العميل عموماً بمفهوم **hydration**.

### لماذا تعمل دالة builder أكثر من مرة؟

لنتناول المثال التالي.

```dart
Page(
  path: '/',
  builder: (data) {
    print('جارٍ إنشاء الصفحة.');

    return [
      Block.h1('الصفحة الرئيسية'),
    ];
  },
)
```

يمكن أن تعمل هذه الدالة أثناء إنشاء الخادم لمستند HTML وكذلك أثناء تجهيز العميل للواجهة.

كما يمكن إعادة تقييمها أثناء استدعاء `setState()` وأثناء التنقل بين الصفحات داخل التطبيق.

لذلك يجب عليك تجنب تنفيذ عمليات ذات آثار جانبية مثل الآتي داخل `builder`.

- إدخال سجل جديد في قاعدة البيانات.
- بدء عملية دفع.
- إرسال بريد إلكتروني.
- إنشاء مؤقتات جديدة باستمرار.
- إرسال طلب HTTP في كل إعادة تقييم.

تتمثل المسؤولية الأساسية لدالة `builder` في إنشاء واجهة المستخدم انطلاقاً من البيانات المتاحة.

[الاطلاع على الشيفرة المصدرية | توليد HTML على جانب الخادم](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[الاطلاع على الشيفرة المصدرية | آلية بدء تشغيل العميل](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[الاطلاع على الشيفرة المصدرية | العميل التفاعلي](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. نقل البيانات من الخادم إلى العميل

لنقل البيانات التي نحصل عليها على الخادم إلى صفحة ما، يمكننا الاستفادة من التابع `Server.getPage()`.

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

بعد ذلك يمكننا استخدام هذه البيانات داخل `app.dart`.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('المستوى: ${data['level']}'),
  ],
)
```

ولكن كيف تُنقل هذه البيانات بين الخادم والعميل؟

يحول Tutisella! كائن `data` المعطى للصفحة إلى صيغة JSON أولاً.

```dart
final json = jsonEncode(data);
```

ثم يطبّق ترميزي UTF-8 و Base64.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

وتُضاف القيمة الناتجة إلى قسم `head` في مستند HTML.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

عند بدء تشغيل العميل، تُقرأ هذه البيانات ويُفك ترميزها وتُحوّل مجدداً إلى كائن Dart `Map`.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

وهكذا يستطيع الخادم والعميل إنشاء الواجهة اعتماداً على بيانات الصفحة نفسها.

### هل Base64 آمن؟

**Base64 هي طريقة ترميز. ولا توفر سرية تشفيرية.**

يمكن فك ترميز بيانات Base64 المرسلة إلى المتصفح بسهولة.

يتسبب الاستخدام التالي في مشكلة أمنية خطيرة.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'كلمة-مرور-سرية',
    'privateApiKey': 'مفتاح-سري',
  },
);
```

حتى لو عرضت قيمة `username` فقط داخل `builder`، فإن الحقول الأخرى تُضمّن في مستند HTML.

لذلك يجب أن ترسل فقط الحقول التي يحتاج إليها العميل.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

كما يجب أن تكون البيانات المرسلة قابلة للتحويل إلى صيغة JSON.

## 10. إرسال الطلبات إلى الخادم باستخدام Client.send

بعد زيارة المستخدم للصفحة، قد يحتاج إلى التواصل مع الخادم مجدداً.

على سبيل المثال:

- الاستعلام عن حالة مخزون منتج ما.
- تحديث بيانات المستخدم.
- إضافة كتاب إلى المفضلة.
- تنفيذ تسجيل دخول المستخدم.
- جلب نتائج البحث.

يوفر Tutisella! ثلاثة توابع أساسية لهذه العمليات.

| التابع | بيئة العمل | المهمة |
|---|---|---|
| `Client.send()` | العميل | يرسل بيانات JSON إلى الخادم. |
| `Server.read()` | الخادم | يتحقق من طلب HTTP ويقرأ البيانات. |
| `Server.reply()` | الخادم | ينشئ استجابة بصيغة JSON. |

تتم عملية التواصل على النحو التالي.

```text
العميل                             الخادم
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                           العمليات
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          استجابة JSON            │
   │                                  │
   ▼                                  ▼
تحديث الواجهة
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

ترسل هذه العملية طلب HTTP `POST` إلى المصدر نفسه.

يكون جسم الطلب بصيغة JSON.

```json
{
  "id": "42"
}
```

ينشئ Tutisella! ترويسات HTTP اللازمة تلقائياً.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

يمكن قراءة الطلب الواصل إلى الخادم داخل `handle`.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

يعيد `Server.read()` القيمة `null` عند فشل التحقق. ويجهز Tutisella! استجابة الخطأ المعنية تلقائياً.

### Server.reply()

يُستخدم لإرسال نتيجة العملية المنفذة على الخادم إلى العميل.

```dart
return Server.reply({
  'success': true,
  'title': 'طائر النمنمة',
});
```

على جانب العميل، يتم الحصول على الاستجابة الناجحة كـ `Map<String, dynamic>`.

```dart
if (result != null) {
  print(result['title']);
}
```

في الاستجابات الفاشلة لـ HTTP، أو أخطاء الاتصال، أو استجابات JSON غير الصالحة، يسجل `Client.send()` الخطأ ويعيد `null`.

[الاطلاع على الشيفرة المصدرية | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[الاطلاع على الشيفرة المصدرية | Server.read و Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. مثال تطبيقي: الاستعلام عن مخزون الكتب

لنفترض أننا نطور تطبيقاً لبيع الكتب.

يُحفظ على الخادم اسم الكتاب ورقمه والكمية الإجمالية الموجودة في المستودع.

نريد أن يعرف المستخدم ما إذا كان الكتاب متوفراً في المخزون أم لا. ولكن عدد الكتب الموجودة في المستودع هو معلومة خاصة بالشركة.

لندرس مشاركة البيانات بين الخادم والعميل من خلال هذا المثال.

### الخادم | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'طائر النمنمة',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': 'رقم الكتاب غير صالح.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': 'لم يتم العثور على الكتاب.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### العميل | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: 'تحقق من حالة المخزون',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              'تعذر الحصول على معلومات المخزون.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? 'متوفر في المخزون.'
                : 'غير متوفر في المخزون.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### لنتتبع تدفق البيانات

عندما يزور المستخدم الصفحة الرئيسية، يرسل الخادم بيانات الصفحة التالية.

```json
{
  "id": "42",
  "title": "طائر النمنمة"
}
```

عندما ينقر المستخدم على زر الاستعلام عن المخزون، يرسل العميل البيانات التالية.

```json
{
  "id": "42"
}
```

يقيّم الخادم كمية المخزون الموجودة لديه.

```dart
book.stock > 0
```

ثم يرسل نتيجة العملية فقط إلى العميل.

```json
{
  "available": true
}
```

في هذا المثال أنشأنا فصلاً واعياً بين المعلومات التي يمتلكها الخادم والمعلومات التي يمكن للعميل الوصول إليها.

| المعلومة | الخادم | العميل |
|---|---|---|
| رقم الكتاب | `42` | `42` |
| اسم الكتاب | طائر النمنمة | طائر النمنمة |
| كمية المخزون | `7` | لم تُرسل |
| حالة المخزون | `true` | `true` |

في تطبيق حقيقي يمكن استخدام سجل مأخوذ من قاعدة البيانات بدلاً من المتغير `book`. ولن يتغير المبدأ الأساسي للتواصل.

## 12. كيف نخزن المعلومات الحساسة؟

عند تطوير تطبيق ما، قد تحتاج إلى معلومات خاصة مثل الآتي.

- اسم المستخدم وكلمة المرور لقاعدة البيانات
- مفاتيح API الخاصة
- بيانات الوصول إلى خدمات البريد الإلكتروني
- مفاتيح أنظمة الدفع
- مفاتيح التوقيع والتشفير

يجب عدم تضمين هذه المعلومات في ترجمة العميل.

### الاستخدام الخاطئ

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

إذا استُخدمت هذه القيمة في عملية على جانب العميل، فقد تُضمّن في مخرجات JavaScript.

كما أن تعريف المتغير كمتغير خاص لا يحل هذه المشكلة.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

يوفر المحرف `_` في Dart تقييداً للوصول على مستوى المكتبة فقط. ولا يضمن سرية القيمة داخل التطبيق المترجم.

### استخدام متغيرات بيئة الخادم

يمكنك الحصول على المعلومات الخاصة من بيئة تشغيل الخادم.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

يجب استخدام هذا الملف على جانب الخادم فقط.

```dart
// my_app.dart

import 'server/configuration.dart';
```

قبل إجراء استدعاء لخدمة ما، يمكنك التحقق من الإعدادات المطلوبة.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'الخدمة غير متاحة.'},
    statusCode: 503,
  );
}
```

يُبلغ العميل خادمه بالعملية التي يريد تنفيذها. ويستخدم الخادم المفتاح الخاص اللازم للتواصل مع الخدمة الخارجية، ويرسل إلى العميل النتيجة التي ينبغي مشاركتها فقط.

```text
المتصفح
    │
    │ طلب عملية
    ▼
خادم Tutisella!
    │
    │ مفتاح API خاص
    ▼
خدمة خارجية
    │
    │ استجابة الخدمة
    ▼
خادم Tutisella!
    │
    │ نتيجة قابلة للمشاركة
    ▼
المتصفح
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### انتبه إلى مجلد Assets

يحتوي مجلد `assets` في مشروع Tutisella! على الموارد العامة التي ستُقدّم للمتصفح.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

على سبيل المثال، يمكن الوصول إلى الملف `config.json` عبر العنوان التالي.

```text
http://localhost:8884/assets/config.json
```

لذلك يجب ألا تحفظ ملفات الإعدادات الخاصة، أو النسخ الاحتياطية لقاعدة البيانات، أو ملفات `.env`، أو المفاتيح السرية في مجلد `assets`.

إن قراءتك لملف ما على الخادم فقط باستخدام `Assets.readFile()` أو `Assets.readJson()` لا يجعل ذلك الملف خاصاً.

## 13. الوثوق بالبيانات الواردة من العميل

أحد المبادئ الأمنية المهمة في التواصل بين الخادم والعميل هو التحقق من جميع البيانات الواردة من العميل.

لنفترض أن الطلب التالي أُرسل في تطبيق تسوق.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

يمكن للمستخدم تعديل هذا الطلب المرسل من المتصفح.

فالخادم الذي يقبل صحة معلومة السعر بناءً على القيمة المرسلة من العميل فقط قد ينفذ عمليات بأسعار خاطئة.

النهج الأنسب هو أن يبلّغ العميل عن المنتج الذي يريد شراءه والكمية فقط.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

أما الخادم فينفذ العمليات التالية بنفسه.

1. يتحقق من هوية المستخدم.
2. يعثر على المنتج المعني في قاعدة البيانات.
3. يتحقق من صلاحية الكمية المطلوبة.
4. يحصل على السعر الحالي من مصدر بيانات موثوق.
5. يتحقق من حالة المخزون.
6. يحسب المبلغ الإجمالي.
7. يتحقق من صلاحية المستخدم لتنفيذ العملية.
8. ينفذ العملية عند استيفاء الشروط المطلوبة.

وينطبق المبدأ نفسه على أدوار المستخدمين وصلاحيات الوصول.

```dart
if (isAdmin) {
  // Yönetim panelini görüntüle
}
```

إخفاء زر الإدارة على جانب العميل لا يعني أن عملية الخادم المعنية مغلقة أمام المستخدمين غير المصرح لهم.

**يجب أن يُتخذ قرار منح الصلاحيات دائماً من قِبل الخادم.**

## 14. فحوصات الاتصال في Tutisella!

يعمل `Client.send()` و `Server.read()` داخل Tutisella! وفق قواعد اتصال محددة.

| الفحص | السلوك الافتراضي |
|---|---|
| طريقة HTTP | `POST` |
| نوع المحتوى | `application/json` |
| جسم الطلب | كائن JSON |
| حد حجم طلب العميل | 1 MiB |
| حد حجم قراءة الخادم | 1 MiB |
| مهلة العميل | 20 ثانية |
| مهلة قراءة الخادم | 10 ثوانٍ |
| مصدر طلب العميل | المصدر نفسه |
| إعادة توجيه HTTP | تُرفض من قِبل `Client.send()`. |

تُعبّر بعض أخطاء التحقق على جانب الخادم برموز حالة HTTP التالية.

| رمز HTTP | الوصف |
|---|---|
| `400` | بنية JSON أو بنية بيانات غير صالحة |
| `403` | مصدر طلب غير مسموح به أو ترويسة طلب مفقودة |
| `404` | تعذر العثور على العملية المعنية |
| `405` | طريقة HTTP غير مدعومة |
| `408` | تجاوز مهلة قراءة الطلب |
| `413` | تجاوز حجم الطلب للحد المسموح |
| `415` | نوع محتوى غير مدعوم |
| `500` | خطأ غير متوقع في الخادم |

تنظم هذه الفحوصات نقل البيانات وترفض طلبات معينة غير صالحة.

ولكن وجود ترويسة `X-Tutisella-Request` أو مطابقة الطلب لبنية JSON المتوقعة لا يثبت هوية المستخدم.

يجب تنفيذ عمليات المصادقة وإدارة الجلسات وصلاحيات الوصول والتحقق من البيانات الخاص بالتطبيق بشكل منفصل.

## 15. معمارية المشروع المقترحة

مع نمو تطبيق Tutisella! الخاص بك، سيسهل تنظيم شيفرات الخادم والعميل والشيفرات المشتركة في مجلدات مختلفة عملية التطوير.

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

بنية المجلدات هذه هي مقترح معماري. لا يفرض عليك Tutisella! تنظيم جميع المجلدات الفرعية في التطبيق بهذا الشكل.

المهم هو إدارة التبعيات بين الملفات بشكل صحيح.

```text
         الخادم              العميل
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
              شيفرات مشتركة
```

يمكن استخدام الشيفرات المشتركة من قِبل كل من الخادم والعميل. ويجب ألا تستورد شيفرات العميل تبعيات خاصة بالخادم.

## الخلاصة

يتيح لك Tutisella! تطوير تطبيقات الخادم والعميل بلغة البرمجة نفسها. ومع ذلك، يوجد حد أمني واضح بين بيئتي العمل.

عند تطوير تطبيق Tutisella!، يجب عليك تبني المبادئ التالية.

1. لا تنسَ أن الملف `app.dart` يُستخدم في كل من الخادم والعميل.
2. نفّذ العمليات الخاصة بالخادم في ملف الدخول أو في وحدات الخادم.
3. لا تضمّن معلومات سرية في تبعيات العميل.
4. استخدم المعامل `sharedFiles` فقط للملفات التي تشاركها عن وعي.
5. افترض أن جميع البيانات المرسلة عبر `Server.getPage()` و `Server.reply()` يمكن قراءتها من قِبل المستخدم.
6. تحقق من البيانات الواردة من العميل على جانب الخادم.
7. اتخذ قرارات المصادقة ومنح الصلاحيات على الخادم.
8. احتفظ في مجلد `assets` فقط بالملفات القابلة للمشاركة.
9. لا تضمّن المعلومات الحساسة في رسائل الأخطاء أو في السجلات.
10. في بيئة الإنتاج، نفّذ التواصل بين العميل والخادم عبر HTTPS.

## الشيفرات المصدرية

إذا أردت فحص معمارية الخادم والعميل في Tutisella! بمزيد من التفصيل، يمكنك الاستفادة من الملفات المصدرية التالية.

| المصدر | المسؤولية |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | تشغيل الخادم وإدارة طلبات HTTP |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | ترجمة شيفرات Dart إلى JavaScript |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | إعادة الترجمة في وضع التطوير |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | تدقيق التبعيات المعتمد على AST |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | توليد HTML ونقل بيانات الصفحة |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | تهيئة العميل ونظام السجلات |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | واجهة العميل وإدارة DOM |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | قراءة طلبات HTTP والرد عليها |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | إرسال البيانات من المتصفح إلى الخادم |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | التصديرات الشرطية الخاصة بالمنصة |