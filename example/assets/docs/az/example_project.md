# Nümunə Layihə

Bu bölmədə sıfırdan kiçik, lakin real bir **Qeyd Dəftəri** veb tətbiqi yaradacaq, inkişaf rejimində işə salacaq və daha sonra yayıma verəcəyik.

Tətbiqimiz aşağıdakı xüsusiyyətlərə malik olacaq:

- Əsas səhifədə qeydləri siyahılama, yeni qeyd əlavə etmə və qeyd silmə
- `/note/:id` ünvanı ilə hər qeyd üçün ayrıca təfərrüat səhifəsi və buferə kopyalama
- `/about` ünvanında statik ixraca hazır Haqqında səhifəsi
- Ortaq tema, üst panel, bildirişlər (`Toast`) və Docker ilə yayıma vermə

## 1. Layihəni yaratma

Terminalı aç və yeni bir Dart layihəsi yaradıb `tutisella` paketini əlavə et.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

Hədəflədiyimiz fayl quruluşu aşağıdakı kimidir:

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

## 2. Ortaq üst paneli yaratma

Əvvəlcə bütün səhifələrdə istifadə edəcəyimiz üst naviqasiya panelini yazaq. `bin/app/components/header.dart` faylını yarat.

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'Əsas Naviqasiya',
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
                  .strong('Qeyd Dəftərim'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'Qeydlər'),
              .link('/about', text: 'Haqqında'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. Əsas səhifəni yazma

Əsas səhifədə serverdən gələn qeydləri siyahılayacağıq. İstifadəçi forma vasitəsilə yeni qeyd əlavə edə və ya bir qeydi silə biləcək. `bin/app/pages/home_page.dart` faylını yarat.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'Qeyd Dəftərim',
      description: 'Tutisella ilə hazırlanmış sadə qeyd dəftəri.',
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
              .h1('Qeydlərim'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('Qeyd başlığı boş ola bilməz.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('Qeyd əlavə edilə bilmədi.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('Qeyd əlavə edildi.');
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
                      .formLabel('Başlıq', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: 'Məsələn: Alış-veriş siyahısı',
                        isRequired: true,
                      ),
                      .formLabel('Məzmun', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'Təfərrüatları bura yaz...',
                        rows: 3,
                      ),
                      .submit('Qeyd Əlavə Et'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('Hələ heç bir qeyd əlavə edilməyib.')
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
                                showInfoToast('Qeyd silindi.');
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

## 4. Təfərrüat və Haqqında səhifələrini yazma

Bir qeydə klikləndikdə açılacaq `/note/:id` səhifəsini yazaq. `bin/app/pages/note_detail_page.dart` faylını yarat.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'Qeyd Təfərrüatı',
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
                .h2('Qeyd tapılmadı.'),
                .link('/', text: 'Əsas səhifəyə qayıt'),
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
              .p(body.isEmpty ? 'Bu qeyd üçün açıqlama daxil edilməyib.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('Mətni Kopyala'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('Buferə kopyalandı.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('Geri Qayıt'),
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

İndi statik ixracı göstərmək üçün sadə bir Haqqında səhifəsi yazaq. `bin/app/pages/about_page.dart` faylını yarat.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: 'Haqqında',
      description: 'Qeyd Dəftərim tətbiqi haqqında məlumatlar.',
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
            .h1('Haqqında'),
            .p('Bu tətbiq yalnız Dart və Tutisella! istifadə edilərək hazırlanmışdır.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. Tema və səhifə qeydiyyatı (app.dart)

Səhifələri və ortaq temanı `bin/app.dart` daxilində toplayaq.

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

> Temanı hər səhifədə tətbiq etmək üçün müvafiq səhifə fayllarına (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) `import '../../app.dart';` sətrini əlavə edib `Page(...)` daxilində `theme: appTheme` parametrini ver.

## 6. Server və yönləndirməni yazma (my_notes.dart)

`bin/my_notes.dart` faylını açıb məzmununu aşağıdakı kimi redaktə et.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'Xoş gəldin', 'body': 'Bu ilk nümunə qeydindir.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Qeyd Dəftərim',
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

## 7. İnkişaf rejimində işə salma

İndi tətbiqi işə salaq:

```bash
dart run bin/my_notes.dart
```

Terminalda `http://localhost:8884` ünvanını gördükdə brauzerdən aç.

1. Yeni bir qeyd əlavə edib səhifə yenilənmədən siyahıya düşdüyünü gör.
2. Qeydin başlığına klikləyib `/note/1` təfərrüat səhifəsinə keç və `Mətni Kopyala` düyməsini sına.
3. Üst menyudan `/about` səhifəsinə keç.

İnkişaf rejimində etdiyin hər `.dart` dəyişikliyi avtomatik tərtib olunur və brauzeri yeniləyir.

## 8. Yayıma vermə

Testlərin bitdikdə `bin/my_notes.dart` daxilində `isDebugMode` dəyərini `false` et (və ya mühiti konteyner ilə başlat):

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'Qeyd Dəftərim',
    language: 'tr',
  ),
  handle: ...,
);
```

Daha sonra tətbiqi bir dəfə işə saldıqda və ya Docker ilə qaldırdıqda:

```bash
docker compose up -d --build
```

Tutisella! sənin üçün aşağıdakı faylları hazırlamış olur:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- Statik işarələnmiş `/about` səhifəsi üçün `build/static/about/index.html`
- Layihə kökündə `.dockerignore`, `Dockerfile` və `docker-compose.yml`

## Xülasə

Bu nümunədə Tutisella!-nın əsas hissələrini tək bir tətbiqdə birləşdirdik:

- **Server və müştəri ayrımı:** `my_notes.dart` verilənləri idarə etdi, `app.dart` və səhifələr interfeysi çəkdi.
- **Əlaqə:** Formalar `Client.send` ilə serverə məlumat göndərdi, `Server.read` və `Server.reply` cavablandırdı.
- **Dinamik səhifə:** `handle` üzərindən `/note/:id` sorğusu tutulub `Server.getPage` ilə dolduruldu.
- **Hazır alətlər:** `Icons`, `Clipboard`, `Navigator.goPage` və `Toast` bildirişləri tək sətirlərlə istifadə edildi.