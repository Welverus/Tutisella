# الأصول والاستيراد

لا يقتصر الموقع على شيفرة Dart وحدها، بل تعد الصور ومستندات JSON وملفات Markdown والخطوط وملفات CSS/JS الخارجية جزءا أساسيا من التطبيق.

تقدم Tutisella! الفئة `Assets` لقراءة ملفات المشروع ونشرها، والفئة `Import` لإضافة الموارد الخارجية أو المحلية إلى قسم `head` في الصفحة.

## 1. نشر الملفات الثابتة (Assets.get)

يتم فتح مجلد `assets/` الموجود في جذر المشروع تلقائيا للوصول الخارجي عبر المسار `/assets/...` عند تشغيل الخادم.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

إذا كان اسم الملف يحتوي على مسافات أو أحرف خاصة، يمكنك استخدام الدالة المساعدة `Assets.get` لترميز العنوان بشكل آمن.

```dart
final url = Assets.get('images/kapak görseli.png');
```

ينتج هذا الاستدعاء العنوان `/assets/images/kapak%20g%C3%B6rseli.png`.

## 2. قراءة الملفات وبيانات JSON (`readFile` و `readJson`)

توفر `Assets` طريقتين غير متزامنتين لقراءة الملفات النصية وملفات JSON الموجودة داخل مجلد `assets/`.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| الطريقة | القيمة المرجعة | الوصف |
|---|---|---|
| `Assets.get(path)` | `String` | ينشئ عنوان `/assets/...` آمنا لمسار الملف المحدد. |
| `Assets.readFile(path)` | `Future<String>` | يقرأ الملف كنص. |
| `Assets.readJson(path)` | `Future<dynamic>` | يقرأ الملف ويحلله باستخدام `jsonDecode`. |

> لأسباب أمنية، لا يُسمح بالمسارات التي تحتوي على `..` أو `.` أو `\` أو `:`، ويتم إطلاق `ArgumentError` عند تمرير مسار غير صالح.

### الفرق في عمل `Assets` بين الخادم والعميل

تعمل كل من `Assets.readFile` و `Assets.readJson` في كلتا البيئتين، ولكنها تعتمد آلية مختلفة في الخلفية:

- **على الخادم:** يقرأ مباشرة من نظام الملفات داخل مجلد `assets/` ويرد بالبيانات. قراءة البيانات داخل `handle` قبل رسم الصفحة وتمريرها عبر `Server.getPage(..., data: ...)` أسرع، كما توفر محتوى جاهزا في ملف HTML الأولي لمحركات البحث.
- **على العميل (في المتصفح):** يرسل طلب `GET` (`fetch`) إلى العنوان `/assets/...` لتنزيل الملف.

لتجنب تكرار طلب `fetch` في جهة العميل مع كل إعادة رسم للصفحة، يجب تنفيذ عملية القراءة داخل `initState` ثم استدعاء `setState()`، أو إرسال البيانات مباشرة من الخادم عبر `data` داخل `handle`.

## 3. أصول الحزمة المدمجة (`getTutisellaAsset`)

للوصول من الخادم إلى الشعار أو الأصول المدمجة التي تأتي مع حزمة Tutisella! نفسها، يتم استخدام `getTutisellaAsset`.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

في جهة المتصفح، تُقدَّم هذه الملفات المدمجة بالبادئة `/_tutisella/assets/...`. على سبيل المثال، يمكن الوصول إلى عنوان الشعار الافتراضي عبر `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg`.

## 4. إضافة الموارد إلى الصفحة (`Import`)

لإضافة خط مخصص من Google Font أو خط محلي أو ملف CSS خارجي أو JavaScript أو أيقونة إلى صفحة ما، يمكنك استخدام قائمة `imports` داخل `Page`.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('مصادر مخصصة'),
  ],
)
```

| المنشئ | الوصف |
|---|---|
| `Import.googleFont(name, {weights})` | يحمّل الخط عبر Google Fonts مع خاصية `display=swap`. |
| `Import.localFont(name, path, {weight, italic})` | يولّد قاعدة `@font-face` لملف الخط المحلي الموجود داخل `assets/`. |
| `Import.css(url)` | يربط ملف تنسيق CSS خارجيا أو محليا بالصفحة. |
| `Import.js(url, {defer = true})` | يربط ملف JavaScript بالصفحة، ويضيف `defer` افتراضيا. |
| `Import.favicon(url)` | يضيف أيقونة تبويب مخصصة للصفحة. |

يأخذ `Import.localFont` في معامله الثاني مسار الملف نسبة إلى مجلد `assets/` (مثل `fonts/ozel.woff2`)، وينشئ العنوان تلقائيا عبر `Assets.get`.

## 5. أخطاء شائعة

**كتبت `Assets.readFile('/assets/docs/a.md')` ولكن الملف لم يُعثر عليه.**
تبدأ `Assets.readFile` و `Assets.readJson` القراءة من داخل مجلد `assets/` أصلا. يجب كتابة `'docs/a.md'` أو `'docs.json'` دون إضافة `/assets/` في البداية.

**يعاد تشغيل استدعاء `Assets.readJson` في المتصفح عند كل نقرة.**
إذا وضعت عملية القراءة مباشرة داخل جسم `builder`، فسيتم إرسال طلب شبكة جديد عند كل استدعاء لـ `setState()`. نفّذ القراءة على الخادم داخل `handle` ومرّرها عبر `data`، أو حمّلها مرة واحدة داخل `initState`.

**أضفت `Import.localFont` ولكن الخط لا يظهر.**
يعرّف `Import.localFont` الملف للصفحة فقط. لكي يستخدم النص هذا الخط، يجب أيضا إضافة `fontFamily: .named('OzelFont')` داخل `TutisellaTheme` أو `Decoration`.

**وضعت صورة جديدة في مجلد `assets/` ولكن الخادم يعيد الخطأ 404.**
يجب أن يكون مجلد `assets/` موجودا عند بدء تشغيل الخادم. تأكد من التعرف على المجلدات المضافة حديثا واكتب المسار بعد `assets/` بدقة مع مراعاة حالة الأحرف الكبيرة والصغيرة.

## الملخص

| الحاجة | الاستخدام |
|---|---|
| إنشاء عنوان لصورة أو ملف وسائط | `Assets.get('images/a.png')` |
| قراءة ملف نصي أو ملف Markdown | `await Assets.readFile('docs/giris.md')` |
| قراءة بيانات JSON | `await Assets.readJson('data.json')` |
| إيجاد مسار أصل مدمج داخل الحزمة | `await getTutisellaAsset('...')` |
| تحميل خطوط Google Fonts | `Import.googleFont('...')` |
| تحميل خط محلي | `Import.localFont('Ad', 'fonts/a.woff2')` |
| إضافة ملف CSS أو JS مخصص | `Import.css(...)` / `Import.js(...)` |