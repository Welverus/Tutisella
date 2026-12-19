# تنظيم المشاريع الكبيرة

في التجارب الصغيرة ذات الصفحة الواحدة، من السهل إبقاء جميع الأكواد داخل `app.dart`. ولكن عندما يكبر المشروع وتُضاف عشرات الصفحات، والقوائم العلوية المتكررة، ومناطق التذييل، ومسارات الخادم، يزداد تعقيد الملف الواحد بسرعة.

تتيح لك Tutisella! تقسيم مشروعك إلى مجلدات منظمة دون الإخلال بالحد الفاصل بين الخادم والعميل.

## 1. هيكل المجلدات المقترح

في مشروع Tutisella! متنامٍ، ينبغي فصل جانب الخادم وصفحات الواجهة والمخططات المشتركة والثوابت عن بعضها البعض.

```text
my_app/
├── assets/
│   ├── docs/
│   ├── images/
│   └── lang/
└── bin/
    ├── my_app.dart
    ├── app.dart
    ├── constants/
    │   ├── langs.dart
    │   └── route_names.dart
    ├── server/
    │   └── handles/
    │       └── docs.dart
    └── app/
        ├── pages/
        │   ├── home_page.dart
        │   └── docs_page.dart
        └── schemas/
            ├── top_bar.dart
            └── bottom_bar.dart
```

## 2. ملفات الدخول والتسجيل

### `my_app.dart`

يحتفظ فقط بإعدادات الخادم، وقائمة اللغات، وتوجيهات `handle`، واستدعاء `Tutisella().init(...)`. لا توضع هنا أكواد رسم الصفحات أو الكتل.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'constants/langs.dart';
import 'server/handles/docs.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    defaultLanguage: 'tr',
    languages: langs,
    handle: (request) async {
      final parts = request.url.pathSegments;
      if (parts.firstOrNull == 'docs' && parts.length == 2) {
        return handleDocs(request);
      }
      return null;
    },
  );
}
```

### `app.dart`

يُصدّر تعريف السمة وقائمة الصفحات. وهو الملف المركزي الذي تُجمع فيه جميع الصفحات داخل دالة `pages()` واحدة.

```dart
import 'package:tutisella/tutisella.dart';

import 'app/pages/docs_page.dart';
import 'app/pages/home_page.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
);

List<Page> pages() => [
  homePage(),
  docsPage(),
];
```

## 3. مكونات قابلة لإعادة الاستخدام عبر المخططات (schemas)

يمكنك كتابة القوائم العلوية، والتذييلات، والبطاقات، أو النوافذ المنبثقة التي تظهر في عدة صفحات كدوال صغيرة تحت `app/schemas/`.

```dart
import 'package:tutisella/tutisella.dart';

Block topBar({required int activePage}) {
  return .row(
    mainAlignment: .spaceBetween,
    decoration: Decoration(
      width: .percent(100),
      padding: .symmetric(vertical: 14, horizontal: 24),
    ),
    contents: [
      .h2('Tutisella!'),
      .row(
        gap: .px(16),
        contents: [
          .link('/', text: Lang.get('nav_home')),
          .link('/docs', text: Lang.get('nav_docs')),
        ],
      ),
    ],
  );
}
```

عند استخدامها داخل صفحة يكفي استدعاء الدالة فقط. أما المخططات التي تعيد أكثر من كتلة فيمكنك إضافتها باستخدام معامل الانتشار بصيغة `...bottomBar()`.

## 4. الصفحات (pages) والمعالجات (handles)

تُكتب كل صفحة في ملفها الخاص كدالة تعيد `Page`.

- الملفات الموجودة داخل `app/pages/` تُترجم برمجياً للمتصفح أيضاً. لذلك يجب ألا تحتوي أبداً على `dart:io` أو مشغل قاعدة بيانات أو مفتاح API سري.
- الملفات الموجودة داخل `server/handles/` لا يستوردها سوى `my_app.dart`. وتُجرى هنا استعلامات قاعدة البيانات، أو قراءات `Assets.readFile(...)`، أو فحوصات `Session`، ثم تُرسل النتيجة إلى الصفحة عبر `Server.getPage(path, data: ...)`.

## 5. الثوابت والملفات المشتركة

يمكن حفظ قوائم الثوابت النقية التي يحتاجها كل من الخادم والعميل (مثل `langs.dart`) في مجلد `constants/` منفصل.

لكن إذا استورد كل من `my_app.dart` (أو `server/`) و `app.dart` (أو `app/`) الملف نفسه، فسيوقفه فحص الأمان باعتباره ملفاً متعارضاً. وإذا كان لديك ملف ثوابت آمن يحتاج كلاهما لقراءته فعلاً، فيجب التصريح عنه صراحةً عبر `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. الأخطاء الشائعة

**استوردت عن طريق الخطأ ملفاً من تحت `server/` داخل ملف صفحة.**
يوقف المترجم عملية البناء لمنع التسرب إلى العميل. أنشئ تدفق البيانات بين معالج الخادم والصفحة عبر `Server.getPage(..., data: ...)` أو `Client.send(...)` وليس عبر `import`.

**استخدمت `Page.info` في المخطط لكنه لم يتحدث عند تكبير الشاشة.**
عرّف المخطط كدالة واجعل قراءة قيمة `Page.info` تتم بشكل متجدد أثناء استدعاء `builder` الخاص بالصفحة.

**نقلت ملف `app.dart` إلى مجلد آخر ولم يعد المشروع يفتح.**
تبحث Tutisella! أثناء البناء عن ملف `app.dart` بجانب نقطة الدخول. يمكنك تقسيم الصفحات الفرعية إلى ما تشاء من المجلدات، لكن يجب أن يبقى ملف `app.dart` بجانب ملف الدخول الرئيسي.

## الملخص

| المجلد / الملف | دوره | أين يعمل؟ |
|---|---|---|
| `bin/my_app.dart` | تشغيل الخادم والتقاط المسارات | الخادم فقط |
| `bin/server/handles/` | منطق الأعمال، تجهيز البيانات، التفويض | الخادم فقط |
| `bin/app.dart` | السمة ونقطة تسجيل `pages()` | الخادم والعميل |
| `bin/app/pages/` | تعريفات الصفحات | الخادم والعميل |
| `bin/app/schemas/` | أجزاء الواجهة المشتركة | الخادم والعميل |
| `bin/constants/` | القيم الثابتة (قد يتطلب `sharedFiles`) | حسب الحاجة |
