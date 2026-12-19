# الاعتراض عبر Handle

عندما تزور موقعًا إلكترونيًا، يرسل متصفحك طلب HTTP إلى الخادم المعني. يقوم الخادم بتقييم هذا الطلب ويعيد استجابة HTTP.

قد تكون هذه الاستجابة مستند HTML، أو بيانات JSON، أو صورة، أو ملفًا، أو نصًا مباشرًا.

عندما تعرّف `Page` داخل Tutisella!، يتم تنفيذ عمليات مثل تقييم الطلبات الواردة وإنشاء مستند HTML المعني تلقائيًا.

ولكن في بعض الحالات قد ترغب في جلب معلومات من قاعدة البيانات قبل إنشاء الصفحة، أو التحقق من صلاحيات المستخدم، أو إرجاع استجابة API مباشرة.

يمكنك تنفيذ هذه العمليات باستخدام الدالة `handle`.

## 1. ما هو Handle؟

`handle` هي دالة تتيح لك معالجة طلبات HTTP الواردة إلى خادم Tutisella! على مستوى التطبيق.

تُمرّر كمعامل إلى التابع `Tutisella().init()` عند تشغيل تطبيقك.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      print(request.url.path);

      return null;
    },
  );
}
```

في هذا المثال نطبع عنوان كل طلب يصل إلى الدالة `handle` في وحدة تحكم الخادم.

عندما تزور العنوان `http://localhost:8884/about` من متصفحك، يمكنك رؤية مخرج مشابه لما يلي في وحدة التحكم.

```text
about
main.js
```

لا تنسَ أن المتصفح قد يرسل عدة طلبات HTTP عند زيارة صفحة ويب واحدة. إذ يمكن جلب ملفات JavaScript والصور والموارد الأخرى عبر طلبات HTTP منفصلة.

### تعريف دالة Handle

تم تعريف `handle` في الشيفرة المصدرية لـ Tutisella! على النحو التالي.

```dart
FutureOr<Response?> Function(Request request)? handle
```

يمكننا استخلاص أربع نتائج مهمة من هذا التعريف.

- استخدام `handle` اختياري.
- تستقبل كائن `Request` كمعامل.
- يمكن أن تعمل بشكل متزامن أو غير متزامن.
- يمكن أن تُرجع كائن `Response` أو `null`.

[عرض الشيفرة المصدرية | إعداد خادم Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request و Response

يستفيد Tutisella! من حزمة [Shelf](https://pub.dev/packages/shelf) الموجودة في بيئة Dart لإدارة طلبات واستجابات HTTP.

لهذا السبب يمكنك استخدام الصنفين `Request` و `Response` مباشرة عبر Tutisella!.

### Request

يمثل `Request` طلب HTTP المرسل من العميل إلى الخادم.

لنفرض أنه تمت زيارة العنوان التالي.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

يمكننا الوصول إلى المعلومات المختلفة الخاصة بهذا الطلب على النحو التالي.

```dart
handle: (request) async {
  print(request.method);
  print(request.url.path);
  print(request.url.pathSegments);
  print(request.url.queryParameters);
  print(request.requestedUri);
  print(request.headers);

  return null;
},
```

| الخاصية | قيمة مثال |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | ترويسات طلب HTTP |

توجد هنا نقطة تفصيلية يجب الانتباه إليها بشكل خاص.

قيمة `request.url.path` لا تبدأ بالمحرف `/`. أما قيمة `path` التي نستخدمها في الصنف `Page` فتبدأ بالمحرف `/`.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

في الطلبات الموجهة إلى الصفحة الرئيسية ستكون قيمة `request.url.path` سلسلة نصية `String` فارغة.

[Dart Shelf | توثيق Request](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

يمثل `Response` استجابة HTTP التي سيرسلها الخادم إلى العميل.

لننشئ مثالًا بسيطًا.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('مرحبا بالعالم!');
  }

  return null;
},
```

الآن عندما تزور العنوان `http://localhost:8884/hello` ستظهر لك العبارة التالية.

```text
مرحبا بالعالم!
```

لم نحتج إلى تعريف أي `Page` لهذه العملية.

يوفر الصنف `Response` توابع بانية متعددة تقابل رموز حالة HTTP مختلفة.

| الاستخدام | رمز HTTP | الوصف |
|---|---|---|
| `Response.ok()` | `200` | تمت معالجة الطلب بنجاح. |
| `Response.movedPermanently()` | `301` | تم نقل المورد بشكل دائم. |
| `Response.found()` | `302` | يتم توجيه العميل إلى عنوان آخر. |
| `Response.badRequest()` | `400` | طلب غير صالح. |
| `Response.forbidden()` | `403` | لا يوجد إذن للوصول. |
| `Response.notFound()` | `404` | لم يتم العثور على المورد. |
| `Response.internalServerError()` | `500` | حدث خطأ داخل الخادم. |

يمكنك أيضًا إنشاء استجابة HTTP مخصصة.

```dart
return Response(
  201,
  body: 'تم إنشاء السجل بنجاح.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | توثيق Response](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. ماذا يعني Return null؟

لفهم مبدأ عمل الدالة `handle` يجب أن نستوعب دور العبارة `return null`.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('مرحبا!');
  }

  return null;
},
```

في هذا المثال نجيب بأنفسنا عن الطلب المرسل إلى العنوان `/hello`. أما معالجة الطلبات الأخرى فنتركها لـ Tutisella!.

| القيمة المُرجعة | السلوك |
|---|---|
| `Response` | تُرسل استجابة HTTP المُعدّة إلى العميل. |
| `Server.getPage()` | يتم إنشاء الصفحة المعنية وإرجاع استجابة HTTP. |
| `Server.reply()` | يتم إرجاع استجابة HTTP بصيغة JSON. |
| `null` | يستمر السلوك الافتراضي لـ Tutisella! لطلبات HTTP العادية. |

على سبيل المثال، قد يؤدي الاستخدام التالي إلى تعطيل عمل التطبيق.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('مرحبا!');
  }

  return Response.notFound('غير موجود.');
},
```

لأننا أرسلنا استجابة `404` لجميع العناوين باستثناء `/hello`. ويشمل ذلك صفحاتنا المسجلة، وملف `/main.js`، والموارد المقدمة عبر `/assets/`.

للإبقاء على الطلبات التي لا تعالجها بشكل خاص، يجب أن تستخدم عادةً `return null`.

> في طلبات Tutisella! الخاصة المرسلة عبر `Client.send()` والتي لا يُعثر لها على مقابل، ينشئ الخادم تلقائيًا استجابة خطأ JSON برمز الحالة `404`.

## 4. التحقق من أساليب HTTP

عند تقييم طلب HTTP، يمكننا بالإضافة إلى العنوان التحقق من الأسلوب الذي أُرسل به الطلب أيضًا.

| أسلوب HTTP | الغرض العام للاستخدام |
|---|---|
| `GET` | قراءة مورد |
| `POST` | إرسال بيانات أو إنشاء مورد جديد |
| `PUT` | تحديث مورد بالكامل |
| `PATCH` | تحديث مورد جزئيًا |
| `DELETE` | حذف مورد |
| `HEAD` | جلب ترويسات استجابة المورد |

من الممكن تنفيذ عمليات مختلفة عبر العنوان نفسه.

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('تم سرد الكتب.');

      case 'POST':
        return Response.ok('تم استلام طلب إضافة كتاب.');

      default:
        return Response(
          405,
          headers: {'Allow': 'GET, POST'},
        );
    }
  }

  return null;
},
```

في هذا المثال يقبل العنوان `/api/books` أسلوبي `GET` و `POST` فقط.

عند استخدام أسلوب غير مدعوم تُرسل استجابة `405 Method Not Allowed`.

## 5. إرجاع صفحة باستخدام Server.getPage

لنفرض أننا نريد إنشاء صفحة تفاصيل كتاب.

عندما يزور المستخدم العنوان `/books/42` نريد أن يعثر الخادم على الكتاب المعني وينشئ صفحة باستخدام معلومات الكتاب.

أولًا لنعرّف صفحتنا داخل `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('رقم الكتاب: ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

الآن لننشئ مصدر بيانات تجريبيًا في الملف الذي نشغّل منه تطبيقنا.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': 'طائر النمنمة',
    'author': 'رشاد نوري غونتكين',
  },
  '43': {
    'title': 'مادونا ذات معطف الفرو',
    'author': 'صباح الدين علي',
  },
};

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;

      if (parts.length == 2 && parts.first == 'books') {
        if (request.method != 'GET' &&
            request.method != 'HEAD') {
          return Response(
            405,
            headers: {'Allow': 'GET, HEAD'},
          );
        }

        final id = parts[1];
        final book = books[id];

        if (book == null) {
          return Response.notFound('لم يتم العثور على الكتاب.');
        }

        return Server.getPage(
          '/${request.url.path}',
          data: book,
        );
      }

      return null;
    },
  );
}
```

الآن عندما نزور العنوان `/books/42` سيتم إنشاء المحتوى التالي.

```text
طائر النمنمة
رشاد نوري غونتكين
رقم الكتاب: 42
```

### ما الذي حدث في الخلفية؟

1. أرسل المتصفح طلب HTTP إلى العنوان `/books/42`.
2. قيّمت الدالة `handle` عنوان الطلب.
3. تم الحصول على القيمة `42` عبر `pathSegments`.
4. تم العثور على الكتاب المعني من مصدر البيانات.
5. تم تمرير معلومات الكتاب إلى التابع `Server.getPage()`.
6. عثر Tutisella! على الصفحة `/books/:id`.
7. تم تنفيذ دالة `builder` الخاصة بالصفحة.
8. تم إرسال مستند HTML المُنشأ إلى المتصفح.

نتيجة لهذه العمليات يمتلك الكائن `data` الذي تستقبله دالة `builder` البنية التالية.

```json
{
  "title": "طائر النمنمة",
  "author": "رشاد نوري غونتكين",
  "routeParams": {
    "id": "42"
  }
}
```

نحن أرسلنا قيمتي `title` و `author`. أما الحقل `routeParams` فقد أنشأه Tutisella! تلقائيًا من عنوان الصفحة الديناميكي.

في تطبيق حقيقي يمكنك استخدام قاعدة بيانات أو نظام ملفات أو خدمة خارجية بدلًا من المتغير `books` في مثالنا.

[عرض الشيفرة المصدرية | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[عرض الشيفرة المصدرية | إنشاء الصفحة](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. إرجاع الصفحة وإجراء إعادة التوجيه

عند استخدام `Server.getPage()` توجد قاعدة مهمة يجب الانتباه إليها.

يفرض Tutisella! تطابق عنوان الطلب الوارد مع عنوان الصفحة المراد إنشاؤها.

على سبيل المثال، لطلب وارد إلى العنوان `/books/42` يكون الاستخدام التالي صحيحًا.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

ولكن الاستخدامات التالية تسبب عدم تطابق في العنوان.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

في هذه الحالة يعيد Tutisella! استجابة برمز الحالة `400`.

عند العمل مع العناوين الديناميكية يمكنك استخدام مسار الطلب الحالي.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

إذا كنت تريد توجيه المستخدم فعليًا إلى عنوان آخر فيمكنك الاستفادة من عمليات إعادة توجيه HTTP.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

بعد أن يستلم المتصفح استجابة `302` يرسل طلبًا جديدًا إلى العنوان `/profile`.

[عرض الشيفرة المصدرية | التحقق من عنوان الصفحة](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. قراءة معاملات Query

معاملات Query هي معلومات إضافية تُرسل بعد المحرف `?` داخل عنوان URL.

```text
/search?q=dart&page=2&limit=10
```

يمكنك الوصول إلى هذه المعاملات عبر `request.url.queryParameters`.

```dart
handle: (request) async {
  if (request.url.path == 'search') {
    final params = request.url.queryParameters;

    final query = params['q'] ?? '';
    final page = int.tryParse(params['page'] ?? '') ?? 1;
    final limit = int.tryParse(params['limit'] ?? '') ?? 10;

    return Server.getPage(
      '/search',
      data: {
        'query': query,
        'page': page,
        'limit': limit,
      },
    );
  }

  return null;
},
```

بعد ذلك يمكننا استخدام هذه البيانات في الصفحة المعنية.

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('نتائج البحث'),
    .p('الكلمة المطلوبة: ${data['query']}'),
    .p('الصفحة: ${data['page']}'),
    .p('حد النتائج: ${data['limit']}'),
  ],
)
```

يتم الحصول على معاملات Query كـ `String`. عند التعامل مع القيم الرقمية يجب إجراء تحويل النوع والتحقق بشكل منفصل من نطاقات القيم المقبولة.

## 8. إنشاء استجابة JSON باستخدام Server.reply

يمكنك إنشاء خدمات API الخاصة بك داخل Tutisella!.

يقوم التابع `Server.reply()` بتحويل كائن `Map<String, dynamic>` الممرر إليه إلى صيغة JSON وإرساله إلى العميل مع ترويسات HTTP المناسبة.

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'الخادم يعمل.',
      'version': '1.0.0',
    });
  }

  return null;
},
```

عندما نزور العنوان `/api/status` نحصل على استجابة JSON التالية.

```json
{
  "success": true,
  "message": "الخادم يعمل.",
  "version": "1.0.0"
}
```

يمكنك أيضًا تحديد رمز حالة HTTP بنفسك.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'لم يتم العثور على الكتاب.',
  },
  statusCode: 404,
);
```

يستخدم `Server.reply()` رمز الحالة `200` افتراضيًا وينشئ ترويسات HTTP التالية.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. استقبال البيانات من العميل باستخدام Server.read

يوفر Tutisella! ثلاثة توابع متوافقة فيما بينها لتبادل البيانات المعتمد على JSON بين العميل والخادم.

| التابع | بيئة العمل | المهمة |
|---|---|---|
| `Client.send()` | العميل | يرسل البيانات إلى الخادم. |
| `Server.read()` | الخادم | يتحقق من الطلب الوارد ويقرأ بيانات JSON. |
| `Server.reply()` | الخادم | يرسل استجابة JSON إلى العميل. |

لنحضّر خدمة استعلام عن الكتب باستخدام مصدر البيانات `books` الذي أنشأناه في مثال الكتاب السابق.

### جانب الخادم

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': 'رقم كتاب غير صالح.'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': 'لم يتم العثور على الكتاب.'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### جانب العميل

```dart
Block.button(
  text: 'جلب الكتاب',
  onClick: (details) async {
    final result = await Client.send(
      '/api/books/find',
      {'id': '42'},
    );

    if (result == null) return;

    print(result['title']);
    print(result['author']);
  },
)
```

عند النقر على الزر يرسل العميل طلب `POST` إلى الخادم. يتحقق الخادم من الطلب، ويعثر على الكتاب المعني، ويعيد نتيجته بصيغة JSON.

```json
{
  "title": "طائر النمنمة",
  "author": "رشاد نوري غونتكين"
}
```

لا يلزم إعادة تحميل الصفحة أثناء هذه العملية.

عند فشل الطلب أو عندما يعيد الخادم رمز حالة HTTP غير ناجح، يسجل `Client.send()` الخطأ ويعيد `null`.

### ما الفحوصات التي يجريها Server.read؟

يجري `Server.read()` عدة عمليات تحقق قبل قراءة البيانات الواردة.

| الفحص | السلوك الافتراضي |
|---|---|
| أسلوب HTTP | يُقبل `POST` فقط. |
| نوع المحتوى | يجب أن يكون `application/json`. |
| ترويسة طلب Tutisella! | يتم البحث عن `X-Tutisella-Request: 1`. |
| مصدر الطلب | تُجرى فحوصات المصدر ونفس الأصل. |
| الحد الأقصى لحجم البيانات | 1 MiB |
| مهلة الانتظار | 10 ثوانٍ |
| بنية البيانات | يجب أن تكون كائن JSON. |

يمكنك تغيير بعض المعاملات حسب حاجتك.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

عندما يفشل التحقق تصبح قيمة `Server.read()` مساوية لـ `null`. ويعدّ Tutisella! استجابة خطأ HTTP المعنية تلقائيًا.

لهذا السبب يجب عليك إجراء التحقق التالي بعد عملية القراءة.

```dart
if (body == null) return null;
```

لا تحل هذه الفحوصات محل عمليات مصادقة المستخدم أو التحقق من الصلاحيات.

[عرض الشيفرة المصدرية | Server.read و Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[عرض الشيفرة المصدرية | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. كيف يعمل Handle في الخلفية؟

يمكننا تبسيط الترتيب العام لمعالجة الطلبات في خادم Tutisella! وعرضه على النحو التالي.

```text
طلب HTTP
    │
    ├── فحص الحالة
    │
    ├── طابور الطلبات
    │
    ├── إدارة الجلسات
    │
    ├── خدمات Tutisella! الداخلية
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response → إرسال الاستجابة
    │               │
    │               └── null → السلوك الافتراضي
    │
    ├── ملفات إعدادات النشر
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── مطابقة الصفحات وتوليد HTML
```

قد يتم تقييم الخدمات الداخلية لـ Tutisella! مثل رفع الملفات وسجلات العميل والتحقق من إصدار التطوير قبل الدالة `handle`.

أما معالجة الطلبات على مستوى التطبيق فيديرها التابع `Server.dispatch()`.

يستفيد هذا التابع من آلية [Zone](https://api.dart.dev/dart-async/Zone-class.html) في Dart لإنشاء سياق تنفيذ خاص بكل طلب.

وبذلك تتمكن التوابع الساكنة مثل `Server.getPage()` و `Server.read()` من الوصول إلى المعلومات الخاصة بالطلب الذي تتم معالجته في تلك اللحظة.

كما أنه عند حدوث خطأ غير ملتقط داخل `handle`، يسجل `Server.dispatch()` الخطأ ويحاول إنشاء استجابة خطأ HTTP مناسبة.

[عرض الشيفرة المصدرية | خوارزمية Server.dispatch](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. تنظيم شيفرات الخادم

مع نمو تطبيقك قد يؤدي تعريف جميع العمليات مباشرة داخل `init()` إلى صعوبة قراءة الشيفرة.

يمكنك نقل الدالة `handle` إلى ملف منفصل.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── handle.dart
│   ├── books.dart
│   └── authentication.dart
└── app/
    └── pages/
        ├── home.dart
        └── books.dart
```

### server/handle.dart

```dart
import 'package:tutisella/tutisella.dart';

Future<Response?> handleRequest(Request request) async {
  final path = request.url.path;

  if (path == 'api/status') {
    return Server.reply({
      'online': true,
    });
  }

  return null;
}
```

### my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/handle.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}
```

وبذلك يمكنك إدارة عمليات الخادم وواجهة المستخدم في ملفات مختلفة.

## 12. أمور يجب الانتباه إليها من الناحية الأمنية

تعمل الدالة `handle` في جانب الخادم. لذلك يمكن تنفيذ اتصالات قواعد البيانات ومفاتيح API الخاصة وعمليات المصادقة والتحقق من الصلاحيات هنا أو في الملفات التي يستخدمها الخادم فقط.

ولكن يجب ألّا تنسى أن جميع البيانات التي ترسلها إلى العميل يمكن للمستخدم فحصها.

على سبيل المثال، الاستخدام التالي غير آمن.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'كلمة-المرور-السرية',
    'apiKey': 'مفتاح-api-السري',
  },
);
```

يحوّل Tutisella! البيانات الممررة إلى الصفحة إلى صيغة JSON، ويرمّزها بـ Base64، ويضيفها إلى مستند HTML المُنشأ.

Base64 ليس أسلوب تشفير. حتى البيانات التي لا تعرضها داخل الواجهة يمكن للمستخدم قراءتها.

يجب أن ترسل المعلومات التي يحتاجها العميل فقط.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

بالإضافة إلى ذلك يجب الانتباه إلى القواعد التالية.

- تحقق من جميع البيانات الواردة من العميل في جانب الخادم.
- تحقق من صلاحية المستخدم لتنفيذ العملية المعنية.
- لا ترسل المعلومات الحساسة عبر `Server.reply()` أو `Server.getPage()`.
- لا تستورد الملفات الخاصة بالخادم من داخل `app.dart`.
- لا تعرض للمستخدم أخطاء قاعدة البيانات أو تفاصيل الأخطاء الداخلية مباشرة.

يمتلك Tutisella! أيضًا آلية تفحص تبعيات الخادم والعميل أثناء البناء.

[عرض الشيفرة المصدرية | فحص التبعيات](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## الملخص

تتيح لك `handle` إدارة طلبات HTTP الخاصة بتطبيق Tutisella! برمجيًا.

| الحاجة | الأسلوب الذي يمكن استخدامه |
|---|---|
| معرفة عنوان الطلب | `request.url.path` |
| الحصول على أجزاء العنوان | `request.url.pathSegments` |
| قراءة معاملات Query | `request.url.queryParameters` |
| معرفة أسلوب HTTP | `request.method` |
| إرجاع استجابة نصية | `Response.ok()` |
| إنشاء صفحة | `Server.getPage()` |
| قراءة بيانات JSON | `Server.read()` |
| إرجاع استجابة JSON | `Server.reply()` |
| التوجيه إلى عنوان آخر | `Response.found()` |
| متابعة السلوك الافتراضي | `return null` |

بهذه البنية يمكنك داخل تطبيق Tutisella! نفسه إنشاء صفحات ويب ديناميكية، وتنفيذ عمليات قواعد البيانات، وتطوير خدمات HTTP API الخاصة بك.