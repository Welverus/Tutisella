# مشروع تطبيقي

في هذا القسم سننشئ من الصفر تطبيق ويب صغيراً لكنه واقعي وهو **دفتر الملاحظات**، وسنشغله في وضع التطوير ثم نطلقه للإنتاج.

سيحتوي تطبيقنا على الميزات التالية:

- عرض قائمة الملاحظات في الصفحة الرئيسية، وإضافة ملاحظة جديدة وحذف ملاحظة
- صفحة تفاصيل منفصلة لكل ملاحظة عبر المسار `/note/:id` مع زر للنسخ إلى الحافظة
- صفحة «حول» جاهزة للتصدير الثابت على المسار `/about`
- سمة مشتركة، وشريط علوي، وإشعارات (`Toast`) والنشر عبر Docker

## 1. إنشاء المشروع

افتح الطرفية وأنشئ مشروع Dart جديداً ثم أضف حزمة `tutisella`.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

بنية الملفات التي سنعتمدها هي كالتالي:

```text
my_notes/
├── bin/
│   ├── my_notes.dart
│   ├── app.dart
│   └── app/
│       ├── components/
│       │   └── header.dart
│       └── pages/
│           ├── home_page.dart
│           ├── note_detail_page.dart
│           └── about_page.dart
└── pubspec.yaml
```

## 2. إنشاء الشريط العلوي المشترك

لنكتب أولاً شريط التنقل العلوي الذي سنستخدمه في جميع الصفحات. أنشئ الملف `bin/app/components/header.dart`.

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'التنقل الرئيسي',
    decoration: Decoration(
      width: .percent(100),
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .row(
        mainAlignment: .spaceBetween,
        crossAlignment: .center,
        contents: [
          .link(
            '/',
            contents: [
              .row(
                gap: .px(8),
                crossAlignment: .center,
                contents: [
                  .icon(Icons.note, size: 22, color: Colors.turquoise),
                  .strong('دفتر ملاحظاتي'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'الملاحظات'),
              .link('/about', text: 'حول'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. كتابة الصفحة الرئيسية

في الصفحة الرئيسية سنعرض قائمة الملاحظات الواردة من الخادم. سيتمكن المستخدم من إضافة ملاحظة جديدة عبر النموذج أو حذف أي ملاحظة. أنشئ الملف `bin/app/pages/home_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'دفتر ملاحظاتي',
      description: 'دفتر ملاحظات بسيط مبني باستخدام Tutisella.',
      includeInSitemap: true,
    ),
    builder: (data) {
      final serverNotes = (data['notes'] as List?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          <Map<String, dynamic>>[];
      final notes = localNotes ?? serverNotes;
      return [
        .center(
          content: .column(
            gap: .px(20),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1('ملاحظاتي'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('لا يمكن أن يكون عنوان الملاحظة فارغاً.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('تعذر إضافة الملاحظة.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('تمت إضافة الملاحظة.');
                },
                contents: [
                  .column(
                    gap: .px(10),
                    decoration: Decoration(
                      padding: .px(16),
                      backgroundColor: Color(0x171717),
                      borderRadius: .px(12),
                    ),
                    contents: [
                      .formLabel('العنوان', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: 'مثال: قائمة التسوق',
                        isRequired: true,
                      ),
                      .formLabel('المحتوى', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'اكتب التفاصيل هنا...',
                        rows: 3,
                      ),
                      .submit('إضافة ملاحظة'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('لم تتم إضافة أي ملاحظات بعد.')
              else
                .column(
                  gap: .px(10),
                  contents: [
                    for (final note in notes)
                      .row(
                        id: 'note-${note['id']}',
                        mainAlignment: .spaceBetween,
                        crossAlignment: .center,
                        decoration: Decoration(
                          padding: .px(14),
                          backgroundColor: Color(0x171717),
                          borderRadius: .px(10),
                        ),
                        contents: [
                          .link(
                            '/note/${note['id']}',
                            text: note['title'].toString(),
                          ),
                          .button(
                            decoration: Decoration(
                              backgroundColor: Color(0x262626),
                            ),
                            contents: [
                              .icon(Icons.trash, size: 16),
                            ],
                            onClick: (details) async {
                              final response = await Client.send(
                                '/api/notes/delete',
                                {'id': note['id']},
                              );
                              if (response != null && response['ok'] == true) {
                                localNotes = (response['notes'] as List)
                                    .map((e) => Map<String, dynamic>.from(e as Map))
                                    .toList();
                                setState();
                                showInfoToast('تم حذف الملاحظة.');
                              }
                            },
                          ),
                        ],
                      ),
                  ],
                ),
            ],
          ),
        ),
      ];
    },
  );
}
```

## 4. كتابة صفحتي التفاصيل وحول

لنكتب صفحة `/note/:id` التي تفتح عند النقر على أي ملاحظة. أنشئ الملف `bin/app/pages/note_detail_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'تفاصيل الملاحظة',
    ),
    builder: (data) {
      final note = data['note'] as Map<String, dynamic>?;
      if (note == null) {
        return [
          .center(
            content: .column(
              gap: .px(16),
              decoration: Decoration(padding: .px(24)),
              contents: [
                .h2('الملاحظة غير موجودة.'),
                .link('/', text: 'العودة إلى الصفحة الرئيسية'),
              ],
            ),
          ),
        ];
      }
      final title = note['title'].toString();
      final body = note['body'].toString();
      return [
        .center(
          content: .column(
            gap: .px(16),
            decoration: Decoration(
              width: .percent(100),
              maxWidth: .px(640),
              padding: .px(24),
            ),
            contents: [
              appHeader(),
              .h1(title),
              .p(body.isEmpty ? 'لم يتم إدخال وصف لهذه الملاحظة.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('نسخ النص'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('تم النسخ إلى الحافظة.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('رجوع'),
                    ],
                    onClick: (details) => Navigator.goPage('/'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ];
    },
  );
}
```

الآن لنكتب صفحة «حول» بسيطة لتوضيح ميزة التصدير الثابت. أنشئ الملف `bin/app/pages/about_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: 'حول',
      description: 'معلومات حول تطبيق دفتر ملاحظاتي.',
      includeInSitemap: true,
    ),
    builder: (data) => [
      .center(
        content: .column(
          gap: .px(16),
          decoration: Decoration(
            width: .percent(100),
            maxWidth: .px(640),
            padding: .px(24),
          ),
          contents: [
            appHeader(),
            .h1('حول'),
            .p('تم إعداد هذا التطبيق باستخدام Dart وTutisella! فقط.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. السمة وتسجيل الصفحات (app.dart)

لنجمع الصفحات والسمة المشتركة داخل `bin/app.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import 'app/pages/about_page.dart';
import 'app/pages/home_page.dart';
import 'app/pages/note_detail_page.dart';

TutisellaTheme get appTheme => const TutisellaTheme(
      colorScheme: .dark,
    );

List<Page> pages() => [
      homePage(),
      noteDetailPage(),
      aboutPage(),
    ];
```

> لتطبيق السمة في كل صفحة، أضف السطر `import '../../app.dart';` إلى ملفات الصفحات المعنية (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) ومرّر المعامل `theme: appTheme` داخل `Page(...)`.

## 6. كتابة الخادم والتوجيه (my_notes.dart)

افتح الملف `bin/my_notes.dart` وعدّل محتواه ليصبح كالتالي.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'أهلاً بك', 'body': 'هذه أول ملاحظة تجريبية لك.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'دفتر ملاحظاتي',
      language: 'tr',
    ),
    handle: (request) async {
      final path = '/${request.url.path}';
      if (path == '/') {
        return Server.getPage('/', data: {'notes': notes});
      }
      if (path == '/api/notes/add') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final title = body['title']?.toString().trim() ?? '';
        if (title.isEmpty) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        notes.insert(0, {
          'id': '${nextId++}',
          'title': title,
          'body': body['body']?.toString().trim() ?? '',
        });
        return Server.reply({'ok': true, 'notes': notes});
      }
      if (path == '/api/notes/delete') {
        final body = await Server.read(request);
        if (body == null) {
          return Server.reply({'ok': false}, statusCode: 400);
        }
        final id = body['id']?.toString();
        notes.removeWhere((item) => item['id'] == id);
        return Server.reply({'ok': true, 'notes': notes});
      }
      final parts = request.url.pathSegments;
      if (parts.length == 2 && parts.first == 'note') {
        final id = parts[1];
        final note = notes.where((item) => item['id'] == id).firstOrNull;
        if (note == null) {
          return Server.getPage('/404');
        }
        return Server.getPage('/note/$id', data: {'note': note});
      }
      return null;
    },
  );
}
```

## 7. التشغيل في وضع التطوير

لنشغل التطبيق الآن:

```bash
dart run bin/my_notes.dart
```

عندما ترى العنوان `http://localhost:8884` في الطرفية، افتحه في المتصفح.

1. أضف ملاحظة جديدة ولاحظ دخولها إلى القائمة دون إعادة تحميل الصفحة.
2. انقر على عنوان الملاحظة للانتقال إلى صفحة التفاصيل `/note/1` وجرّب زر `نسخ النص`.
3. انتقل إلى صفحة `/about` من القائمة العلوية.

في وضع التطوير، يُعاد تجميع كل تعديل تجريه في ملفات `.dart` تلقائياً ويُحدّث المتصفح.

## 8. الإطلاق للإنتاج

عند الانتهاء من الاختبارات، اجعل قيمة `isDebugMode` في `bin/my_notes.dart` تساوي `false` (أو شغّل البيئة عبر الحاوية):

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'دفتر ملاحظاتي',
    language: 'tr',
  ),
  handle: ...,
);
```

بعد ذلك، عند تشغيل التطبيق مرة واحدة أو رفعه عبر Docker:

```bash
docker compose up -d --build
```

يكون Tutisella! قد جهّز لك الملفات التالية:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- `build/static/about/index.html` لصفحة `/about` المحددة كثابتة
- `.dockerignore` و`Dockerfile` و`docker-compose.yml` في جذر المشروع

## الملخص

في هذا المثال جمعنا الأجزاء الأساسية لـ Tutisella! في تطبيق واحد:

- **فصل الخادم والعميل:** أدار `my_notes.dart` البيانات، بينما رسم `app.dart` والصفحات الواجهة.
- **التواصل:** أرسلت النماذج البيانات إلى الخادم عبر `Client.send`، وردّ الخادم باستخدام `Server.read` و`Server.reply`.
- **الصفحة الديناميكية:** تم التقاط الطلب `/note/:id` عبر `handle` وتعبئته باستخدام `Server.getPage`.
- **الأدوات الجاهزة:** استُخدمت `Icons` و`Clipboard` و`Navigator.goPage` وإشعارات `Toast` بأسطر مفردة.