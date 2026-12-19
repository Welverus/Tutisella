# Tutisella! للذكاء الاصطناعي

مرحباً! إذا طُلب منك تطوير تطبيق ويب باستخدام Tutisella! فأنت في المكان الصحيح. أُعدّ هذا الدليل الموجز لتتمكن من رؤية جميع ميزات إطار العمل بسرعة في صفحة واحدة.

## 1. ما هو Tutisella! والتثبيت

Tutisella! هو إطار عمل ويب متكامل مكتوب بالكامل بلغة Dart ويعمل على كل من جانب الخادم والمتصفح. يُنشئ HTML/CSS على الخادم، ويُصرّف كود Dart الخاص بالعميل إلى JavaScript. لا يتطلب Flutter أو Node.js أو حزمة SDK منفصلة (يكفي Dart SDK `3.14.2`+).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

هيكل المشروع الموصى به:

```text
my_app/
├── assets/
│   ├── docs/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── app/
    │   ├── pages/
    │   ├── schemas/
    │   └── constants/
    └── server/
        └── handles/
```

الاستيراد العام: `import 'package:tutisella/tutisella.dart';` (لا تستورد ما تحت `src/` مباشرة). يجب أن يكون `app.dart` في نفس مجلد ملف الدخول. العنوان الافتراضي هو `http://localhost:8884`.

## 2. البداية (`Tutisella().init`)

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

Future<void> main() => Tutisella().init(
  pages,
  isDebugMode: true,
  systemLanguage: .trTR,
  defaultLanguage: 'tr',
  languages: ['tr', 'en'],
  sharedFiles: ['app/constants/shared.dart'],
  seo: const Seo(title: 'تطبيقي', description: 'الوصف', language: 'tr'),
  handle: (request) async => null,
);
```

- مرّر الدالة `pages` إلى `init()` وليس نتيجة استدعاء `pages()`.
- `isDebugMode: true`: مراقبة الملفات كل 500 مللي ثانية، إعادة تصريف تلقائية، تحديث مباشر عبر `/_tutisella/version`، و`noindex` لمحركات البحث.
- `isDebugMode: false` (أو `TUTISELLA_CONTAINER=1`): وضع الإنتاج.
- معاملات مهمة أخرى: `fileUpload`، `generateDocker`، `gzip`، طابور الطلبات (`RequestQueue`)، `onClientLOG`، `onClientError`.

## 3. `Page` و `Block`

كل صفحة هي كائن `Page`، وكل عنصر واجهة هو كائن `Block`. عندما يكون السياق `Block` يمكن استخدام اختصار النقطة في Dart (`.h1()`، `.column()`).

```dart
Page homePage() => Page(
  path: '/',
  exportStatic: true,
  cacheEnabled: true,
  preloadEnabled: true,
  cacheDuration: const Duration(minutes: 5),
  pageStarted: () {},
  pageClosed: () {},
  builder: (data) => [
    .column(
      mainAlignment: .center,
      crossAlignment: .center,
      gap: .px(12),
      contents: [
        .h1('مرحباً بكم!'),
        .p('إطار عمل Tutisella'),
        .button(text: 'متابعة', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

المكونات الرئيسية:

| الفئة | المكونات |
|---|---|
| التخطيط | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| النصوص | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| الوسائط | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| النماذج | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| الأزرار | `.button`, `.submit`, `.reset` |
| القوائم والجداول | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| التنقل | `.link`, `.nav`, `.download` |

لوسم مخصص استخدم `Block(tag: 'section', id: 'hero', contents: [...])`، وللأجزاء القابلة لإعادة الاستخدام اكتب دوال Dart تُرجع `Block` أو `List<Block>`.

## 4. `Decoration` و `TutisellaTheme` والتصميم المتجاوب

باستخدام `Decoration` يتم تعريف قواعد CSS ككائنات Dart:

```dart
Decoration(
  width: .pxResponsive(isDesktop: 960, isTablet: 680, isMobile: 340),
  padding: .pxResponsive(isDesktop: 24, isMobile: 12),
  backgroundColor: Color(0x171717),
  color: Colors.white,
  borderRadius: .px(12),
  cursor: .pointer,
  raw: {'user-select': 'none'},
)
```

- وحدات القياس: `.px()`، `.percent()`، `.vw()`، `.vh()` وفي الفئات المعتمدة على البكسل `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)`.
- أدوات تنسيق غنية: `Colors`، `Gradient`، `ScrollBar`، `boxShadow`، `backdropFilter`، `transition`، `transform`، `copyWith()`، `merge()`.
- سمة الصفحة العامة: مرّر كائن `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` إلى معامل `Page.theme`.
- نقاط التوقف في `Page.info`: `isMobile` (`<768`)، `isTablet` (`768..1023`)، `isDesktop` (`>=1024`). وكذلك `width`، `height`، `isPortrait`، `isBrowser`، `isDebugMode`، `isStatic`، `path`، `queryParameters`، `prefersDarkMode`، `seo`. الافتراضي للخادم يُعتبر `1024x768`.

## 5. `Attributes` والأحداث

تُمرّر سمات HTML والأحداث عبر `attributes: Attributes(...)` أو مباشرة كمعاملات (`onClick`، `onInput` إلخ) في الكتل الداعمة لها:

```dart
Block.inputText(
  id: 'username',
  placeholder: 'اسم المستخدم',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('فوق العنصر')),
  ),
  onInput: (details) => print(details.value),
)
```

من خلال `EventDetails` تتوفر `value`، `checked`، `key`، `clientX`، `clientY`، `target`، `currentTarget` و `preventDefault()`.

## 6. إدارة الحالة (`setState` و `State`)

- `setState()`: يُستدعى بدون معاملات؛ بعد تغيّر متغيرات Dart يعيد تقييم شجرة الصفحة ويُحدّث عقد DOM المتغيرة.
- `State(id)`: يدير مكوناً مفرداً يحمل معرفاً ثابتاً بشكل مباشر: `setText()`، `setValue()`، `getValue()`، `getText()`، `setVisible()`، `setDecoration()`، `setAttributes()`، `setContents()`، `setBlock()`، `setChecked()`، `setEnabled()`، `addContent()`، `removeContent()`، `getWidth()`، `getHeight()`، `focus()`، `blur()`، `remove()`، `reset()`.

## 7. التوجيه و `handle`

أضف الصفحات إلى قائمة `pages()`. تُقيّم المسارات الديناميكية (`/product/:id` -> `data['routeParams']['id']`) بعد المسارات الثابتة.

- التنقل: `Navigator.goPage()`، `replacePage()`، `backPage()`، `forwardPage()`، `reloadPage()`، `preloadPage()`، `clearPageCache()` و `.link()`.
- `handle(request)`: يُستخدم على الخادم لإرجاع استجابة API مخصصة أو صفحة ديناميكية. أرجع `null` للمتابعة في التدفق العادي.
- `Server.getPage('/product/123', data: {...})`: يُستخدم فقط داخل `handle`؛ يجب أن يطابق العنوان المُمرّر عنوان الطلب. نظراً لإرسال `data` إلى المتصفح لا تضع فيه معلومات سرية.

## 8. الاتصال بين الخادم والعميل والأمان

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

على جانب الخادم يُستخدم `Server.read(request)` (يتحقق من الطريقة والمصدر ونوع المحتوى والحجم ومهلة الانتظار) و `Server.reply({...})`. تتوفر `TransferException` لأخطاء نقل البيانات.

الأمان والعزل:

- `DependencyCheck`: يفحص أشجار تبعيات الخادم والعميل عبر AST؛ إذا اكتشف `dart:io` أو `dart:isolate` أو `dart:ffi` أو `shelf` أو وحدات الخادم داخل `app.dart` فإنه يلغي التصريف.
- تُحدّد ملفات الثوابت/النماذج النقية المشتركة عبر `sharedFiles`.
- يقرأ `Assets.readFile` / `Assets.readJson` ما تحت `assets/` فقط؛ ويرفض المسارات التي تحتوي على `..` أو `.` أو `\` أو `:`.

## 9. تعدد اللغات (`Lang`)

- تحتفظ ملفات `assets/lang/<dil>.json` (`tr.json`، `en.json`...) بقاموس مفتاح-قيمة (تُدعم العناصر النائبة مثل `{name}`).
- عند تمرير `languages` و `defaultLanguage` في `init()`، تأخذ العناوين تلقائياً البادئة `/<dil>/...`، ويُوجّه الجذر `/` إلى اللغة الافتراضية، ويُنشأ `sitemap.xml` لكل لغة.
- على العميل والخادم: `Lang.current`، `Lang.defaultCode`، `Lang.supported`، `Lang.get('key')`، `Lang.set('en')`.
- لغة وحدة التحكم (`systemLanguage`): `.trTR`، `.enEN`، `.deDE`، `.frFR`، `.zhCN`، `.ptPT`، `.arSA`، `.hiIN`، `.azAZ`، `.koKR`، `.jaJP`.

## 10. الأصول والاستيراد و Markdown والكود

- `Assets.get('logo.png')`، `await Assets.readFile('...')`، `await Assets.readJson('...')`.
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`، `Import.css('/assets/style.css')`، `Import.js('/assets/script.js')`.
- `Block.markdown(text)` و `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. الجلسة والتخزين

- `Session` المعتمد على ملفات تعريف الارتباط على الخادم: `Session.setSession()`، `Session.getSession()`، `Session.removeSession()` (تحقق من الصلاحيات على الخادم).
- `TutisellaDB('my_app')` المعتمد على IndexedDB في المتصفح: `add()`، `get()`، `getBox()`، `contains()`، `remove()`، `removeBox()`، `clear()`.

## 12. الأنظمة الجاهزة ورفع الملفات والأيقونات

| الحاجة | API |
|---|---|
| الإشعارات | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| الحوارات والنوافذ المنبثقة | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| الحافظة | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| المنتقيات | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| رفع الملفات | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| الأيقونات | `Block.icon`, `Icons`, `IconWeight` |

## 13. الرسوم المتحركة ومحرك الألعاب

- كتل الانتقال: `animatedOpacity`، `animatedScale`، `animatedRotation`، `animatedSlide`، `animatedContainer`، وللسلوك `Motion`.
- الخط الزمني: `animate()`، `MotionFrame`، `MotionTimeline`.
- الألعاب ثنائية الأبعاد: `gameSurface()`، `startGame()`، `GameLoop`، `PhysicsWorld`، `PhysicsBody`، `ParticleEmitter`.

## 14. تحسين محركات البحث (SEO) والنشر وتصحيح الأخطاء

- `Seo`: العنوان، الوصف، canonical URL، favicon، Open Graph، بطاقات Twitter، robots و JSON-LD (`Tutisella().init()` عام، `Page` لكل صفحة).
- المخرجات: `robots.txt`، `sitemap.xml`، `manifest.json`، التصدير الثابت (`exportStatic: true` -> `build/static/`، للمسارات الثابتة فقط)، Docker (`generateDocker`)، فحص الصحة (`/_tutisella/health`).
- تصحيح الأخطاء: تُنقل `print()` والأخطاء في المتصفح عبر `/_tutisella/log` إلى طرفية الخادم (`[CLIENT]`)؛ ويمكن التقاطها عبر `onClientLOG` و `onClientError`.

## 15. البنية الداخلية والقواعد الحرجة للذكاء الاصطناعي

- **التدفق:** الخادم (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`، و Dart `Zone` لعزل الطلبات) والعميل (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff).
- لا تستخدم ودجات Flutter (`BuildContext`، `StatelessWidget`، `StatefulWidget`).
- لا تُضف `dart:io` أو كوداً خاصاً بالخادم داخل `app.dart`.
- `Page.builder` متزامنة؛ لا تستخدم بداخلها `await` أو طلبات HTTP مستمرة أو مؤقتات (قم بتحميل البيانات في `handle` أو `pageStarted` أو الأحداث).
- `setState()` بدون معاملات؛ أعطِ معرفاً ثابتاً وفريداً لـ `State`.
- لا تخزّن بيانات خاصة بالمستخدم في المتغيرات العامة للخادم.
- لا تمس مسارات `/_tutisella/` ولا ملف `main.js` المُنشأ.
- لا تخترع واجهة API لا تعرفها؛ تحقق من التوقيعات وافحص الكود باستخدام `dart analyze`.
