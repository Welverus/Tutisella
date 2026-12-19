# उदाहरण प्रोजेक्ट

इस अनुभाग में हम शून्य से एक छोटा लेकिन वास्तविक **नोटबुक** वेब एप्लिकेशन बनाएंगे, इसे डेवलपमेंट मोड में चलाएंगे, और फिर इसे लाइव करेंगे।

हमारे एप्लिकेशन में निम्नलिखित विशेषताएं होंगी:

- होम पेज पर नोट्स की सूची बनाना, नया नोट जोड़ना और नोट हटाना
- `/note/:id` पते के साथ प्रत्येक नोट के लिए अलग विवरण पृष्ठ और क्लिपबोर्ड पर कॉपी करना
- `/about` पते पर स्टैटिक एक्सपोर्ट के लिए तैयार हमारे बारे में पृष्ठ
- साझा थीम, शीर्ष बार, सूचनाएं (`Toast`) और Docker के साथ लाइव करना

## 1. प्रोजेक्ट बनाना

टर्मिनल खोलें और एक नया Dart प्रोजेक्ट बनाकर `tutisella` पैकेज जोड़ें।

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

हमारा लक्षित फ़ाइल ढांचा इस प्रकार है:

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

## 2. साझा शीर्ष बार बनाना

सबसे पहले वह शीर्ष नेविगेशन बार लिखते हैं जिसका उपयोग हम सभी पृष्ठों पर करेंगे। `bin/app/components/header.dart` फ़ाइल बनाएं।

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'Ana Gezinme',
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
                  .strong('Not Defterim'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'Notlar'),
              .link('/about', text: 'Hakkında'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. होम पेज लिखना

होम पेज पर हम सर्वर से आने वाले नोट्स की सूची दिखाएंगे। उपयोगकर्ता फॉर्म के माध्यम से नया नोट जोड़ सकेगा या किसी नोट को हटा सकेगा। `bin/app/pages/home_page.dart` फ़ाइल बनाएं।

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'Not Defterim',
      description: 'Tutisella ile yapılmış basit not defteri.',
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
              .h1('Notlarım'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('Not başlığı boş olamaz.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('Not eklenemedi.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('Not eklendi.');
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
                      .formLabel('Başlık', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: 'Örneğin: Alışveriş listesi',
                        isRequired: true,
                      ),
                      .formLabel('İçerik', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'Ayrıntıları buraya yaz...',
                        rows: 3,
                      ),
                      .submit('Not Ekle'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('Henüz hiç not eklenmemiş.')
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
                                showInfoToast('Not silindi.');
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

## 4. विवरण और हमारे बारे में पृष्ठ लिखना

किसी नोट पर क्लिक करने पर खुलने वाला `/note/:id` पृष्ठ लिखते हैं। `bin/app/pages/note_detail_page.dart` फ़ाइल बनाएं।

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'Not Detayı',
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
                .h2('Not bulunamadı.'),
                .link('/', text: 'Ana sayfaya dön'),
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
              .p(body.isEmpty ? 'Bu not için açıklama girilmemiş.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('Metni Kopyala'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('Panoya kopyalandı.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('Geri Dön'),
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

अब स्टैटिक एक्सपोर्ट दिखाने के लिए एक सरल हमारे बारे में पृष्ठ लिखते हैं। `bin/app/pages/about_page.dart` फ़ाइल बनाएं।

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: 'Hakkında',
      description: 'Not Defterim uygulaması hakkında bilgiler.',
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
            .h1('Hakkında'),
            .p('Bu uygulama yalnızca Dart ve Tutisella! kullanılarak hazırlanmıştır.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. थीम और पृष्ठ पंजीकरण (app.dart)

पृष्ठों और साझा थीम को `bin/app.dart` में एकत्र करते हैं।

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

> प्रत्येक पृष्ठ पर थीम लागू करने के लिए संबंधित पृष्ठ फ़ाइलों (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) में `import '../../app.dart';` पंक्ति जोड़ें और `Page(...)` के अंदर `theme: appTheme` पैरामीटर दें।

## 6. सर्वर और रूटिंग लिखना (my_notes.dart)

`bin/my_notes.dart` फ़ाइल खोलें और उसकी सामग्री को नीचे दिए अनुसार संपादित करें।

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'Hoş geldin', 'body': 'Bu ilk örnek notun.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Not Defterim',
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

## 7. डेवलपमेंट मोड में चलाना

अब एप्लिकेशन को चलाते हैं:

```bash
dart run bin/my_notes.dart
```

टर्मिनल में `http://localhost:8884` पता दिखने पर इसे ब्राउज़र में खोलें।

1. नया नोट जोड़ें और देखें कि पृष्ठ रीफ्रेश हुए बिना वह सूची में आ जाता है।
2. नोट के शीर्षक पर क्लिक करके `/note/1` विवरण पृष्ठ पर जाएं और `Metni Kopyala` बटन आज़माएं।
3. शीर्ष मेनू से `/about` पृष्ठ पर जाएं।

डेवलपमेंट मोड में आपके द्वारा किया गया प्रत्येक `.dart` बदलाव स्वतः संकलित होता है और ब्राउज़र को रीफ्रेश करता है।

## 8. लाइव करना

जब आपका परीक्षण पूरा हो जाए तो `bin/my_notes.dart` में `isDebugMode` का मान `false` करें (या कंटेनर के साथ परिवेश प्रारंभ करें):

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'Not Defterim',
    language: 'tr',
  ),
  handle: ...,
);
```

इसके बाद जब आप एप्लिकेशन को एक बार चलाते हैं या Docker के साथ शुरू करते हैं:

```bash
docker compose up -d --build
```

Tutisella! आपके लिए निम्नलिखित फ़ाइलें तैयार कर देगा:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- स्टैटिक चिह्नित `/about` पृष्ठ के लिए `build/static/about/index.html`
- प्रोजेक्ट रूट में `.dockerignore`, `Dockerfile` और `docker-compose.yml`

## सारांश

इस उदाहरण में हमने Tutisella! के मुख्य भागों को एक ही एप्लिकेशन में जोड़ा:

- **सर्वर और क्लाइंट का विभाजन:** `my_notes.dart` ने डेटा को प्रबंधित किया, `app.dart` और पृष्ठों ने इंटरफ़ेस तैयार किया।
- **संचार:** फॉर्म ने `Client.send` के माध्यम से सर्वर को डेटा भेजा, `Server.read` और `Server.reply` ने उत्तर दिया।
- **डायनामिक पृष्ठ:** `handle` के माध्यम से `/note/:id` अनुरोध को पकड़ा गया और `Server.getPage` के साथ भरा गया।
- **तैयार उपकरण:** `Icons`, `Clipboard`, `Navigator.goPage` और `Toast` सूचनाओं का उपयोग एक-एक पंक्ति में किया गया।
