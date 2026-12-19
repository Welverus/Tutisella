# النشر والإطلاق

أثناء التطوير ترغب في اختبار صفحاتك بسرعة؛ أما عند النشر فتبرز أهمية السرعة والأمان والضغط والحماية من الضغط العالي وقابلية النقل.

تفصل Tutisella! بين وضعي التطوير والإنتاج عبر معاملات `Tutisella().init()`؛ وتجهّز بنفسها الترجمة والتصدير الثابت والضغط وقائمة انتظار الطلبات وملفات Docker.

## 1. وضع التطوير ووضع الإنتاج (isDebugMode)

القيمة الافتراضية لـ `isDebugMode` هي `false`. والفروق الأساسية بين الوضعين هي كما يلي:

| الميزة | `isDebugMode: true` | `isDebugMode: false` |
|---|---|---|
| العنوان الذي يستمع إليه | `127.0.0.1:8884` | `0.0.0.0:8884` |
| ترجمة العميل | يراقب التغييرات، ويحدّث مباشرةً | ينتج JS محسّناً بالكامل (`build/main.js`) |
| `robots.txt` | يغلق كل الزحف (`Disallow: /`) | يُنشأ وفق قواعد `Seo` |
| `/sitemap.xml` | يُرجع `404` | يُقدّم إذا كان `siteUrl` موجوداً |
| ملفات تعريف ارتباط `Session` | تعمل عبر HTTP | محمية بـ `Secure` و `__Host-` |
| توليد Docker | لا يتم | يتم إذا كان `generateDocker: true` |
| التصدير الثابت | لا يتم | تُنشأ صفحات `exportStatic: true` |

> إذا كان متغير البيئة `TUTISELLA_CONTAINER=1` معرّفاً، تنتقل Tutisella! تلقائياً إلى وضع الإنتاج حتى لو كان مكتوباً في الكود `isDebugMode: true`.

## 2. مثال بدء التشغيل للإنتاج

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: false,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'تطبيقي',
      language: 'tr',
    ),
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: Duration(seconds: 5),
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,
    generateDocker: true,
  );
}
```

يبث الخادم في كلا الوضعين عبر المنفذ `8884` ويوفر عنوان فحص صحة مستقل عن قائمة الانتظار: `GET /_tutisella/health` (الاستجابة: `200 OK`).

## 3. الترجمة و sharedFiles

في وضع الإنتاج، عند بدء `Tutisella().init()` تُترجم الشيفرة الموجودة داخل `app.dart` إلى JavaScript وتُكتب في ملف `build/main.js`.

قبل الترجمة تجري Tutisella! تدقيقاً للتبعيات. فإذا ربطت حزمة خاصة بالخادم (مثل `dart:io` أو `shelf` أو مشغل قاعدة بيانات) بالصفحات الموجودة في جهة العميل، فستتوقف الترجمة لأسباب أمنية.

إذا كانت لديك ملفات مساعدة يحتاج كل من الخادم والعميل إلى استخدامها بشكل مشترك، فيجب التصريح عنها عبر `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

تُحل المسارات انطلاقاً من مجلد ملف الدخول. إذا كان ملف الدخول `bin/my_app.dart`، فاستخدم `app/shared/models.dart` للإشارة إلى الملف `bin/app/shared/models.dart`.

## 4. التصدير الثابت (build/static)

لبيئات الاستضافة الخالية من الخادم (CDN أو خوادم الملفات الثابتة) يمكنك إنتاج صفحاتك مسبقاً بصيغة HTML. ويكفي لذلك تمرير `exportStatic: true` في الصفحات المعنية.

```dart
Page(
  path: '/about',
  exportStatic: true,
  seo: const Seo(
    title: 'من نحن',
    includeInSitemap: true,
  ),
  builder: (_) => [
    .h1('من نحن'),
  ],
)
```

في وضع الإنتاج (`isDebugMode: false`)، عند بدء تشغيل الخادم يُنشأ المجلد `build/static/` تلقائياً وتُوضع بداخله الملفات التالية:

- ملف `index.html` لكل صفحة مختارة (مثلاً `/about/index.html`)
- `main.js` و `manifest.json` و `robots.txt` و `sitemap.xml`
- مجلدات `assets/` و `/_tutisella/assets/`

### القيود

- لا يمكن تصدير المسارات الديناميكية مثل `/docs/:id` بشكل ثابت.
- لا يمكن تصدير عناوين الصفحات التي تبدأ بـ `/assets` أو `/_tutisella` بشكل ثابت.
- في الصفحات الثابتة لا تعمل `handle` و `Session` و `Client.send()` و `FileUpload` المعتمدة على الخادم؛ لكن التفاعلات داخل المتصفح (`setState` و `State` والرسوم المتحركة و `Navigator`) تواصل العمل.

يمكنك رفع المجلد الناتج `build/static` مباشرةً إلى أي خدمة استضافة ثابتة.

## 5. النشر باستخدام Docker

عندما يكون `isDebugMode: false` و `generateDocker: true` (الافتراضي)، تنشئ Tutisella! تلقائياً في جذر المشروع الملفات الثلاثة التالية:

- `.dockerignore`
- `Dockerfile`
- `docker-compose.yml`

> إذا كانت هذه الملفات موجودة مسبقاً فلن تكتب Tutisella! فوقها؛ وتُحفظ تعديلاتك الخاصة.

ملف `Dockerfile` المُنشأ تلقائياً:
- يستخدم افتراضياً الصورة `dart:<sdk>-sdk` المتوافقة مع إصدار Dart SDK في النظام (ويمكنك تغييرها عبر `dockerImage` إذا أردت).
- يضبط متغير البيئة `TUTISELLA_CONTAINER=1`.
- يشغّل التطبيق بالمستخدم غير الجذر `tutisella` ويفتح المنفذ `8884`.

ملف `docker-compose.yml` المُنشأ تلقائياً:
- يعرّف المنفذ `8884` بصيغة جاهزة للإتاحة الخارجية (`expose`).
- إذا استخدمت `FileUpload` يربط مجلد الرفع بوحدة التخزين الدائمة `uploads` (`volume`).
- يجري فحص صحة تلقائياً عبر العنوان `/_tutisella/health`.

```bash
docker compose up -d --build
```

إذا كان لديك خادم وكيل عكسي خاص بك (مثل Nginx أو Caddy وغيرها) فيمكنك التوجيه إلى المنفذ `8884`، أو فتحه مباشرةً بإضافة السطر `ports: ["8884:8884"]` داخل `docker-compose.yml`.

### قواعد الصورة المخصصة ومجلد الرفع

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

للتوليد التلقائي لملفات Docker يجب أن يكون ملف البدء داخل مجلد المشروع. كما يجب ألا يكون مسار `FileUpload.directory` داخل مجلدات النظام مثل `bin` أو `lib` أو `assets` أو `build`.

## 6. الضغط (Gzip)

تضغط Tutisella! الاستجابات تلقائياً لتقليل حركة الشبكة وتسريع فتح الصفحات.

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `gzipEnabled` | `true` | يفعّل الضغط أو يعطّله. |
| `gzipLevel` | `6` | مستوى الضغط. |
| `gzipMinSize` | `1024` | لا تُضغط الاستجابات الأصغر من هذا الحجم بالبايت. |

لأسباب تتعلق بالأمان والتوافق، لا تُضغط الاستجابات التي تحتوي على ترويسات `cookie` أو `set-cookie` أو `authorization` أو `range` وكذلك طلبات `HEAD`.

## 7. قائمة انتظار الطلبات

لمنع انهيار الخادم عند الارتفاعات المفاجئة في حركة المرور، تمر الطلبات الواردة عبر طبقة قائمة الانتظار.

| المعامل | الافتراضي | الوصف |
|---|---|---|
| `maxConcurrentRequests` | `100` | الحد الأقصى لعدد الطلبات المعالجة في وقت واحد. |
| `maxQueuedRequests` | `1000` | الحد الأقصى لعدد الطلبات التي يمكن أن تنتظر في الصف. |
| `requestQueueTimeout` | `5 ثوانٍ` | أقصى مدة ينتظرها الطلب في قائمة الانتظار. |

إذا امتلأت قائمة الانتظار أو تم تجاوز مدة الانتظار يُرسل إلى العميل رمز الحالة `503` وترويسة `Retry-After: 1`. وإذا أُعطيت إحدى هذه القيم الثلاث بشكل غير صالح (مثل `maxConcurrentRequests < 1`) فلن يبدأ الخادم.

## 8. قائمة التحقق قبل النشر

- اجعل قيمة `isDebugMode` تساوي `false` (أو استخدم `TUTISELLA_CONTAINER=1`).
- عرّف `siteUrl` صالحاً داخل `Seo` العام.
- إذا كنت تستخدم `FileUpload` فراجع `origin` وضوابط الوصول (`onAuthorize` و `onApprove` و `onAccess`).
- ضع التطبيق خلف وكيل عكسي يوفر HTTPS (خصوصاً لملفات تعريف ارتباط `Session` و `__Host-`).

## 9. الأخطاء الشائعة

**شغّلت الخادم ولكن لا أستطيع الوصول إليه من الخارج.**
ربما بقي `isDebugMode: true` مفعلاً. في وضع التطوير يستمع الخادم على `127.0.0.1` فقط. اجعل `isDebugMode: false` للإنتاج.

**أجريت تعديلات في ملفات Docker، هل ستُعاد تهيئتها عند إعادة التشغيل؟**
لا. تنشئ `DeploymentFiles` الملفات فقط إذا لم تكن موجودة. ولا تمس ملفات `.dockerignore` أو `Dockerfile` أو `docker-compose.yml` الموجودة.

**لم يُنشأ مجلد `build/static`.**
تأكد من أن `isDebugMode: false` ومن تمرير `exportStatic: true` في صفحة واحدة على الأقل.

**أحصل على خطأ تبعية أثناء ترجمة `app.dart`.**
تسرّب ملف أو حزمة خاصة بالخادم إلى جهة العميل. احتفظ بالشيفرة الخاصة بالخادم في ملف منفصل؛ وأضف نماذج البيانات المشتركة إلى قائمة `sharedFiles`.

## الملخص

| الحاجة | استخدم |
|---|---|
| الانتقال إلى وضع الإنتاج | `isDebugMode: false` |
| تضمين الملفات المشتركة في الترجمة | `sharedFiles: [...]` |
| إنتاج مخرجات HTML ثابتة | `exportStatic: true` في الصفحة |
| توليد ملفات Docker | `generateDocker: true` و `dockerImage` |
| ضغط الاستجابات | `gzipEnabled` و `gzipLevel` و `gzipMinSize` |
| الحماية من حركة المرور والحمل | `maxConcurrentRequests` و `maxQueuedRequests` و `requestQueueTimeout` |