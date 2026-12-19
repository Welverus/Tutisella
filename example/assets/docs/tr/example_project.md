# Örnek Proje

Bu bölümde sıfırdan küçük ama gerçek bir **Not Defteri** web uygulaması oluşturacak, geliştirme modunda çalıştıracak ve ardından yayına alacağız.

Uygulamamız şu özelliklere sahip olacak:

- Ana sayfada notları listeleme, yeni not ekleme ve not silme
- `/note/:id` adresiyle her not için ayrı detay sayfası ve panoya kopyalama
- `/about` adresinde statik dışa aktarmaya hazır Hakkında sayfası
- Ortak tema, üst çubuk, bildirimler (`Toast`) ve Docker ile yayına alma

## 1. Projeyi oluşturma

Terminali aç ve yeni bir Dart projesi oluşturup `tutisella` paketini ekle.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

Hedefleyeceğimiz dosya düzeni şu şekildedir:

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

## 2. Ortak üst çubuğu oluşturma

Önce tüm sayfalarda kullanacağımız üst gezinme çubuğunu yazalım. `bin/app/components/header.dart` dosyasını oluştur.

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

## 3. Ana sayfayı yazma

Ana sayfada sunucudan gelen notları listeleyeceğiz. Kullanıcı form ile yeni not ekleyebilecek veya bir notu silebilecek. `bin/app/pages/home_page.dart` dosyasını oluştur.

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

## 4. Detay ve Hakkında sayfalarını yazma

Bir nota tıklandığında açılacak `/note/:id` sayfasını yazalım. `bin/app/pages/note_detail_page.dart` dosyasını oluştur.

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

Şimdi statik dışa aktarmayı göstermek için basit bir Hakkında sayfası yazalım. `bin/app/pages/about_page.dart` dosyasını oluştur.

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

## 5. Tema ve sayfa kaydı (app.dart)

Sayfaları ve ortak temayı `bin/app.dart` içinde toplayalım.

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

> Temayı her sayfada uygulamak için ilgili sayfa dosyalarına (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) `import '../../app.dart';` satırını ekleyip `Page(...)` içinde `theme: appTheme` parametresini ver.

## 6. Sunucu ve yönlendirmeyi yazma (my_notes.dart)

`bin/my_notes.dart` dosyasını açıp içeriğini aşağıdaki gibi düzenle.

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

## 7. Geliştirme modunda çalıştırma

Şimdi uygulamayı çalıştıralım:

```bash
dart run bin/my_notes.dart
```

Terminalde `http://localhost:8884` adresini gördüğünde tarayıcıdan aç.

1. Yeni bir not ekleyip sayfa yenilenmeden listeye girdiğini gör.
2. Notun başlığına tıklayıp `/note/1` detay sayfasına geç ve `Metni Kopyala` butonunu dene.
3. Üst menüden `/about` sayfasına geç.

Geliştirme modunda yaptığın her `.dart` değişikliği otomatik derlenir ve tarayıcıyı yeniler.

## 8. Yayına alma

Testlerin bittiğinde `bin/my_notes.dart` içinde `isDebugMode` değerini `false` yap (veya ortamı konteyner ile başlat):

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

Ardından uygulamayı bir kez çalıştırdığında veya Docker ile kaldırdığında:

```bash
docker compose up -d --build
```

Tutisella! senin için şu dosyaları hazırlamış olur:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- Statik işaretli `/about` sayfası için `build/static/about/index.html`
- Proje kökünde `.dockerignore`, `Dockerfile` ve `docker-compose.yml`

## Özet

Bu örnekte Tutisella!'nın temel parçalarını tek bir uygulamada birleştirdik:

- **Sunucu ve istemci ayrımı:** `my_notes.dart` veriyi yönetti, `app.dart` ve sayfalar arayüzü çizdi.
- **İletişim:** Formlar `Client.send` ile sunucuya veri gönderdi, `Server.read` ve `Server.reply` yanıtladı.
- **Dinamik sayfa:** `handle` üzerinden `/note/:id` isteği yakalanıp `Server.getPage` ile dolduruldu.
- **Hazır araçlar:** `Icons`, `Clipboard`, `Navigator.goPage` ve `Toast` bildirimleri tek satırlarla kullanıldı.