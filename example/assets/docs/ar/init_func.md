# دالة البداية

تُعد الدالة `main()` نقطة البداية التي ينطلق منها تشغيل أي تطبيق Dart. أما في تطبيقات Tutisella!، فنقوم داخل هذه الدالة بإنشاء كائن `Tutisella` واستدعاء الدالة `init()`.

تتولى الدالة `init()` العديد من المهام، بدءاً من تهيئة إعدادات التطبيق وتصريف شيفرة العميل، وصولاً إلى تشغيل خادم HTTP وإدارة الطلبات الواردة.

سنستعرض في هذا القسم معاملات الدالة `init()` والعمليات التي تجري أثناء بدء تشغيل التطبيق.

## 1. تشغيل التطبيق

الطريقة الأساسية لتشغيل تطبيق Tutisella! هي كما يلي:

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

في هذا الاستخدام، تعتمد Tutisella! القيم الافتراضية لجميع خيارات الإعداد.

أما أثناء التطوير، فنوصي عادةً باستخدام الإعدادات التالية:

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

تعمل الدالة `init()` بشكل غير متزامن وتُرجع `Future<void>`. إذا أردت انتظار اكتمال عملية التهيئة، يمكنك استخدام `await`.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[استعراض الشيفرة المصدرية | فئة Tutisella ودالة init](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. معاملات Init

تعريف الدالة `init()` في الشيفرة المصدرية هو كما يلي:

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

المعامل الأول فقط من هذه المعاملات إلزامي. أما المعاملات الأخرى فيمكن ضبطها وفقاً لاحتياجات التطبيق.

| المعامل | القيمة الافتراضية | الوظيفة |
|---|---|---|
| `pages` | إلزامي | دالة توفر صفحات التطبيق. |
| `systemLanguage` | `.enEN` | يحدد لغة رسائل النظام. |
| `languages` | `[]` | لغات التطبيق المدعومة. القائمة الفارغة تعطّل التوجيه متعدد اللغات. |
| `defaultLanguage` | `null` | لغة التطبيق الافتراضية. إذا لم تُحدد أو لم تكن مدعومة، تُستخدم أول لغة في القائمة. |
| `iWorkJustDesign` | `false` | خيار إعداد قديم مخصص لإعادة استخدام البناء السابق. |
| `isDebugMode` | `false` | يدير وضع التطوير. |
| `sharedFiles` | `[]` | يحدد الملفات المسموح بمشاركتها بين الخادم والعميل. |
| `seo` | `Seo()` | يحدد إعدادات SEO العامة للتطبيق. |
| `manifestData` | `{}` | يخصص ملف manifest الخاص بتطبيق الويب. |
| `generateDocker` | `true` | يدير إنشاء ملفات إعداد Docker. |
| `dockerImage` | `null` | يحدد صورة Docker الأساسية. |
| `fileUpload` | `null` | يهيئ نظام رفع الملفات. |
| `maxConcurrentRequests` | `100` | يحدد عدد الطلبات التي يمكن معالجتها بالتزامن. |
| `maxQueuedRequests` | `1000` | يحدد عدد الطلبات التي يمكنها الانتظار في قائمة الانتظار. |
| `requestQueueTimeout` | `5 ثوانٍ` | يحدد المدة التي يمكن للطلب أن ينتظرها في قائمة الانتظار. |
| `gzipEnabled` | `true` | يدير ضغط Gzip. |
| `gzipLevel` | `6` | يحدد مستوى الضغط. |
| `gzipMinSize` | `1024` | يحدد الحد الأدنى لحجم الاستجابة بالبايت لتطبيق الضغط. |
| `handle` | `null` | يُستخدم لمعالجة طلبات HTTP الواردة. |
| `onClientError` | `null` | يلتقط الأخطاء المبلّغ عنها من العميل. |
| `onClientLOG` | `null` | يلتقط سجلات اليومية الأخرى المرسلة من العميل. |

## 3. دالة Pages

يمتلك المعامل الأول للدالة `init()` النوع التالي:

```dart
List<Page> Function() pages
```

يمثل هذا التعبير دالة لا تأخذ أي معاملات وتُرجع `List<Page>`.

يمكن تعريفها داخل `app.dart` بالشكل التالي:

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('الصفحة الرئيسية'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('من نحن'),
    ],
  ),
];
```

يوجد تفصيل مهم هنا يجب الانتباه إليه.

```dart
Tutisella().init(pages);
```

الاستخدام أعلاه صحيح.

```dart
Tutisella().init(pages());
```

أما هذا الاستخدام فيؤدي إلى عدم تطابق الأنواع.

| التعبير | النوع |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

يمثل التعبير `pages` الدالة نفسها، بينما يمثل التعبير `pages()` القائمة الناتجة عن تنفيذ الدالة.

تأخذ Tutisella! الدالة نفسها لتتمكن من إعادة بناء قائمة الصفحات عند الحاجة.

لهذا السبب، يجب تجنب العمليات التي ترغب في تنفيذها مرة واحدة فقط، مثل إنشاء اتصال بقاعدة البيانات أو إنشاء الملفات، داخل `pages()`.

كما تقوم Tutisella! عند تصريف شيفرة العميل باستيراد ملف `app.dart` الموجود في مجلد ملف الدخول واستخدام الدالة `pages` بداخله. لذلك فإن اسم هذا الملف وموقعه واسم الدالة أمور مهمة.

[Dart | الدوال وأنواع الدوال](https://dart.dev/language/functions)

[استعراض الشيفرة المصدرية | مصنف العميل](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. وضعا التطوير والنشر

تمتلك Tutisella! وضعَي تشغيل أساسيين. يحدد المعامل `isDebugMode` أي وضع سيتم استخدامه.

### وضع التطوير

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

عند تفعيل وضع التطوير، تراقب Tutisella! التغييرات التي تطرأ على ملفات Dart داخل المشروع.

عند اكتشاف تغيير، يُعاد تصريف شيفرة العميل. وعند نجاح التصريف، يكتشف المتصفح الإصدار الجديد ويعيد تحميل الصفحة.

تُسمى هذه الآلية **Live Reload**.

تتحقق Tutisella! من تغييرات الملفات بفواصل زمنية قدرها 500 ميلي ثانية.

أما التغييرات التي تجريها على `handle` أو إعدادات `init()` أو شيفرة الخادم الأخرى التي تعمل في جهة الخادم، فتتطلب إعادة تشغيل التطبيق لتطبيقها.

### وضع النشر

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

وضع النشر هو وضع التشغيل الافتراضي. يتم فيه تصريف شيفرة العميل، وتجهيز ملفات التوزيع، وإنشاء مخرجات الصفحات الثابتة إذا كانت مفعلة.

| الميزة | وضع التطوير | وضع النشر |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| عنوان الخادم | `127.0.0.1` | `0.0.0.0` |
| المنفذ | `8884` | `8884` |
| تصريف JavaScript | موجود | موجود |
| إعادة التصريف التلقائي | موجود | غير موجود |
| Live Reload | موجود | غير موجود |
| إنشاء صفحات ثابتة | غير موجود | اختياري |
| إنشاء ملفات Docker | غير موجود | اختياري |
| `noindex` إلزامي | موجود | غير موجود |

يتيح العنوان `0.0.0.0` للخادم الاستماع على جميع واجهات شبكة IPv4 المتاحة. لذلك، في وضع النشر، يعتمد الوصول إلى التطبيق عبر الشبكة على جدار الحماية وإعدادات الشبكة لديك.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

لا يزال هذا المعامل موجوداً في الشيفرة المصدرية الحالية. إلا أنه في الإصدار الحالي، ولدواعٍ أمنية، لا يُسمح بإعادة استخدام تصريف JavaScript السابق.

حتى لو تم تفعيل هذا المعامل، فسيتم إجراء تصريف جديد في وضع النشر.

[استعراض الشيفرة المصدرية | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. لغة النظام

يحدد المعامل `systemLanguage` اللغة التي ستُعرض بها رسائل النظام الصادرة عن Tutisella!.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

خيارات اللغة المتاحة هي:

| القيمة | اللغة |
|---|---|
| `PrintLang.trTR` | التركية |
| `PrintLang.enEN` | الإنجليزية |

يمكنك أيضاً استخدامها بالشكل التالي بالاستفادة من ميزة الاختصار المعتمد على السياق في Dart:

```dart
systemLanguage: .trTR,
```

يؤثر هذا المعامل على رسائل التصريف والتحذيرات وإشعارات الأخطاء وسجلات النظام الأخرى المدعومة.

أما لغة محتوى موقعك الإلكتروني، فيمكنك تحديدها عبر المعامل `language` في الفئة `Seo`.

## 6. إعدادات SEO و Manifest

تتيح لك Tutisella! تعريف معلومات SEO المشتركة التي تسري على جميع صفحات التطبيق من خلال `init()`.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'مكتبتي',
    title: 'مكتبتي',
    description: 'مجموعة كتبي الشخصية.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

تشكل المعلومات المعرفة هنا إعدادات SEO العامة للتطبيق.

إذا كانت لإحدى الصفحات معلومات SEO خاصة بها، تدمج Tutisella! الإعدادات العامة مع إعدادات الصفحة، وتكون الأولوية للقيم المعرفة على مستوى الصفحة.

### Manifest

ملف manifest الخاص بتطبيق الويب هو مستند JSON يزود المتصفحات بمعلومات مثل اسم التطبيق وأيقوناته وعنوان البداية وطريقة العرض.

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'مكتبتي',
    'short_name': 'المكتبة',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

تُنشئ Tutisella! القيم الأساسية اللازمة لملف manifest من إعدادات SEO. ويتم استبدال الحقول الافتراضية المقابلة بالقيم التي تمررها داخل `manifestData`.

تُنشأ الملفات التالية تلقائياً أثناء عملية بدء التشغيل:

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| الملف | الوظيفة |
|---|---|
| `main.js` | يحتوي على شيفرة Dart المصرفة التي ستعمل في المتصفح. |
| `manifest.json` | يحتوي على معلومات manifest الخاصة بتطبيق الويب. |
| `robots.txt` | يحتوي على القواعد الموجهة لزواحف محركات البحث. |
| `sitemap.xml` | يحتوي على عناوين الصفحات المقدمة لمحركات البحث. |

[استعراض الشيفرة المصدرية | إعدادات SEO](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[استعراض الشيفرة المصدرية | إنشاء ملفات التوزيع](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles وفحص الاعتماديات

في تطبيقات Tutisella!، يمكن استخدام شيفرة Dart في بيئتي تشغيل مختلفتين:

- شيفرة Dart التي تعمل على الخادم.
- شيفرة Dart التي تُصرف إلى JavaScript وتعمل في المتصفح.

تختلف الموارد التي تستطيع كلتا البيئتين الوصول إليها. على سبيل المثال، قد يؤدي تضمين اتصال قاعدة بيانات مستخدم على الخادم أو مفتاح API خاص ضمن شيفرة العميل إلى مشكلة أمنية خطيرة.

تفحص Tutisella! اعتماديات الخادم والعميل أثناء التصريف لاكتشاف مشاركة الملفات غير المسموح بها.

مع ذلك، قد ترغب في استخدام بعض الملفات في كلتا البيئتين.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

لنفترض مثلاً وجود نموذج بيانات داخل `book.dart` سنستخدمه في كل من الخادم والعميل:

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

يمكننا السماح صراحةً بمشاركة هذا الملف بين البيئتين:

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

يتم تحليل مسارات الملفات نسبةً إلى المجلد الذي يوجد فيه ملف الدخول الخاص بالتطبيق.

يجب التأكد من أن الملفات التي تضيفها إلى `sharedFiles` مناسبة للعمل في بيئة المتصفح ولا تحتوي على معلومات حساسة.

[استعراض الشيفرة المصدرية | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. قائمة انتظار الطلبات والتزامن

قد تُرسل أعداد كبيرة من طلبات HTTP إلى خادم الويب في وقت واحد. ولضبط استهلاك موارد الخادم، تحتوي Tutisella! على آلية قائمة انتظار للطلبات.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

في هذا الإعداد، يعالج الخادم بحد أقصى 100 طلب في الوقت نفسه.

عند امتلاء سعة المعالجة، تُوضع الطلبات الجديدة في قائمة الانتظار. ويمكن لما يصل إلى 1000 طلب كحد أقصى الانتظار في القائمة.

عند امتلاء قائمة الانتظار أو تجاوز مدة انتظار الطلب 5 ثوانٍ، يُرجع الخادم الاستجابة `503 Service Unavailable`.

```text
طلبات HTTP الواردة
         │
         ▼
    سعة المعالجة
         │
    ┌────┴────┐
    │         │
  متاحة     ممتلئة
    │         │
    ▼         ▼
  معالجة   إدراج في الانتظار
              │
         ┌────┴────┐
         │         │
     توفرت السعة  انتهى الوقت
                  أو القائمة ممتلئة
         │         │
         ▼         ▼
       معالجة     503
```

يحدد `requestQueueTimeout` الوقت المستغرق في قائمة الانتظار فقط، ولا يحد من إجمالي وقت تشغيل الطلب بعد بدء معالجته.

يمكنك ضبط هذه القيم بناءً على سعة المعالج في الخادم، وحجم الذاكرة، والعمليات التي ينفذها التطبيق.

[استعراض الشيفرة المصدرية | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. ضغط Gzip

Gzip هي طريقة ضغط تُستخدم لتقليل حجم البيانات المنقولة عبر HTTP.

وهي مفعلة افتراضياً داخل Tutisella!.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| المعامل | الوصف |
|---|---|
| `gzipEnabled` | يفعّل الضغط أو يعطله. |
| `gzipLevel` | يحدد مستوى الضغط. |
| `gzipMinSize` | يحدد الحد الأدنى لحجم الاستجابة القابلة للضغط. |

تُعد محتويات مثل HTML و CSS و JavaScript و JSON و XML و SVG مناسبة للضغط.

تتحقق Tutisella! قبل ضغط أي استجابة من دعم المتصفح لـ Gzip، ونوع المحتوى، وحجم الاستجابة، وترويسات HTTP المختلفة.

على سبيل المثال، في الإعدادات الافتراضية لا يتم ضغط الاستجابات الأصغر من 1024 بايت. كما تُستثنى الطلبات التي تحتوي على ملفات تعريف الارتباط أو ترويسات التفويض من نطاق الضغط.

[استعراض الشيفرة المصدرية | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. طلبات HTTP وسجلات العميل

يمكنك عبر `init()` التقاط الطلبات الواردة إلى الخادم وسجلات اليومية المرسلة من العميل.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('خطأ في العميل: $error');
  },
  onClientLOG: (log) {
    print('سجل العميل: $log');
  },
);
```

### handle

يتيح لك معالجة طلبات HTTP الواردة على مستوى التطبيق. يمكنك عبر هذه الدالة إنشاء الصفحات، وإرجاع استجابات API، وتنفيذ تفويض المستخدمين.

### onClientError

يتيح لك التقاط الأخطاء المبلّغ عنها إلى الخادم عبر نظام سجلات العميل في Tutisella!.

### onClientLOG

يتيح لك التقاط سجلات اليومية غير المتعلقة بالأخطاء التي يرسلها العميل إلى الخادم.

يمكنك استخدام هذه الدوال لبناء نظام تسجيل خاص بك أو لربط تطبيقك بخدمة خارجية لتتبع الأخطاء.

## 11. إعدادات Docker ورفع الملفات

تستطيع Tutisella! إنشاء ملفات الإعداد اللازمة لتشغيل التطبيق في بيئة Docker تلقائياً.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

في ظل الظروف المناسبة، يتم إنشاء الملفات التالية في وضع النشر:

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

لا تستبدل Tutisella! ملفات إعداد Docker الموجودة مسبقاً.

يتم افتراضياً اختيار صورة Docker متوافقة مع إصدار Dart SDK المستخدم. ويمكنك تحديد الصورة الأساسية بنفسك إذا رغبت.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

إذا كنت لا ترغب في إنشاء ملفات Docker تلقائياً، يمكنك ضبط المعامل `generateDocker` على `false`.

### FileUpload

يُستخدم المعامل `fileUpload` لتهيئة آلية رفع الملفات وتقديمها المدمجة في Tutisella!.

نظراً لأن قيمته الافتراضية هي `null`، يكون نظام رفع الملفات معطلاً في البداية.

يقبل هذا المعامل كائناً من النوع `FileUpload`. وتُضبط مجلدات رفع الملفات وقواعد الوصول عبر الفئة المعنية.

[استعراض الشيفرة المصدرية | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. كيف تعمل Init في الخلفية؟

عند استدعاء الدالة `Tutisella().init()`، يتم تنفيذ سلسلة من عمليات التجهيز.

يمكننا تبسيط هذه العملية وتوضيحها بالشكل التالي:

```text
main()
  │
  └── Tutisella().init()
          │
          ├── تحديد لغة النظام
          ├── التحقق من قيم الإعدادات
          ├── إنشاء قائمة انتظار الطلبات
          ├── تجهيز إعدادات SEO
          ├── تجهيز الموارد الثابتة
          ├── تشغيل نظام رفع الملفات
          ├── إنشاء معرف البناء
          ├── فحص الاعتماديات
          ├── تصريف شيفرة العميل إلى JavaScript
          ├── إنشاء ملفات التوزيع
          ├── إنشاء الصفحات الثابتة عند الحاجة
          ├── تجهيز معالجات طلبات HTTP
          ├── تهيئة إدارة الجلسات
          ├── تهيئة ضغط Gzip
          └── تشغيل خادم HTTP
```

عند اكتمال عملية التشغيل بنجاح، يبدأ التطبيق بتقديم الخدمة عبر المنفذ رقم `8884`.

كما توفر Tutisella! عنوان فحص صحة مدمجاً يتيح لك التحقق مما إذا كان الخادم يعمل أم لا:

```text
http://localhost:8884/_tutisella/health
```

إذا كان الخادم يعمل، فإن إرسال طلب `GET` إلى هذا العنوان يُرجع الاستجابة التالية:

```text
OK
```

يمكن استخدام هذا العنوان بشكل خاص في فحوصات صحة Docker وأنظمة مراقبة الخوادم.

[استعراض الشيفرة المصدرية | خوارزمية بدء تشغيل Tutisella!](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. مثال على إعدادات البداية

لنجمع بعض الميزات التي تعلمناها وننشئ إعدادات بداية لتطبيق مكتبة:

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // الإعدادات العامة
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'مكتبتي',
      title: 'مكتبتي',
      description: 'مجموعة كتبي الشخصية.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': 'مكتبتي',
      'short_name': 'المكتبة',
      'theme_color': '#171717',
    },

    // إدارة الطلبات
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // الضغط
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // طلبات HTTP
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // سجلات العميل
    onClientError: (error) {
      print('خطأ في العميل: $error');
    },
    onClientLOG: (log) {
      print('سجل العميل: $log');
    },
  );
}
```

لا يلزم تعريف جميع هذه المعاملات في كل تطبيق. إذ توفر Tutisella! قيماً افتراضية للخيارات غير المستخدمة.

عند تطوير تطبيق صغير، يمكنك البدء بالمعاملات `pages` و `isDebugMode` و `systemLanguage`، ثم الاستفادة من خيارات الإعداد الأخرى مع تطور احتياجات التطبيق.