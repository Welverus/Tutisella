# Beispielprojekt

In diesem Abschnitt erstellen wir von Grund auf eine kleine, aber echte **Notizbuch**-Webanwendung, führen sie im Entwicklungsmodus aus und veröffentlichen sie anschließend.

Unsere Anwendung wird über folgende Funktionen verfügen:

- Notizen auf der Startseite auflisten, neue Notizen hinzufügen und Notizen löschen
- Separate Detailseite für jede Notiz unter `/note/:id` sowie Kopieren in die Zwischenablage
- Seite „Über“ unter `/about`, bereit für den statischen Export
- Gemeinsames Theme, obere Navigationsleiste, Benachrichtigungen (`Toast`) und Bereitstellung mit Docker

## 1. Projekt erstellen

Öffne das Terminal, erstelle ein neues Dart-Projekt und füge das Paket `tutisella` hinzu.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

Die angestrebte Dateistruktur sieht wie folgt aus:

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

## 2. Gemeinsame obere Navigationsleiste erstellen

Schreiben wir zuerst die obere Navigationsleiste, die wir auf allen Seiten verwenden werden. Erstelle die Datei `bin/app/components/header.dart`.

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'Hauptnavigation',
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
                  .strong('Meine Notizen'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'Notizen'),
              .link('/about', text: 'Über'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. Startseite schreiben

Auf der Startseite listen wir die vom Server kommenden Notizen auf. Über ein Formular können Benutzer eine neue Notiz hinzufügen oder eine Notiz löschen. Erstelle die Datei `bin/app/pages/home_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'Meine Notizen',
      description: 'Ein einfaches Notizbuch, erstellt mit Tutisella.',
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
              .h1('Meine Notizen'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('Der Notiztitel darf nicht leer sein.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('Notiz konnte nicht hinzugefügt werden.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('Notiz hinzugefügt.');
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
                      .formLabel('Titel', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: 'Zum Beispiel: Einkaufsliste',
                        isRequired: true,
                      ),
                      .formLabel('Inhalt', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'Details hier eingeben...',
                        rows: 3,
                      ),
                      .submit('Notiz hinzufügen'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('Noch keine Notizen hinzugefügt.')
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
                                showInfoToast('Notiz gelöscht.');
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

## 4. Detail- und Über-Seite schreiben

Schreiben wir nun die Seite `/note/:id`, die geöffnet wird, wenn eine Notiz angeklickt wird. Erstelle die Datei `bin/app/pages/note_detail_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'Notizdetails',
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
                .h2('Notiz nicht gefunden.'),
                .link('/', text: 'Zurück zur Startseite'),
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
              .p(body.isEmpty ? 'Für diese Notiz wurde keine Beschreibung eingegeben.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('Text kopieren'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('In die Zwischenablage kopiert.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('Zurück'),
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

Schreiben wir nun eine einfache Über-Seite, um den statischen Export zu demonstrieren. Erstelle die Datei `bin/app/pages/about_page.dart`.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: 'Über',
      description: 'Informationen über die App Meine Notizen.',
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
            .h1('Über'),
            .p('Diese Anwendung wurde ausschließlich mit Dart und Tutisella! erstellt.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. Theme und Seitenregistrierung (app.dart)

Fassen wir die Seiten und das gemeinsame Theme in `bin/app.dart` zusammen.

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

> Um das Theme auf jeder Seite anzuwenden, füge in den jeweiligen Seitendateien (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) die Zeile `import '../../app.dart';` hinzu und übergib innerhalb von `Page(...)` den Parameter `theme: appTheme`.

## 6. Server und Routing schreiben (my_notes.dart)

Öffne die Datei `bin/my_notes.dart` und bearbeite ihren Inhalt wie folgt.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'Willkommen', 'body': 'Dies ist deine erste Beispielnotiz.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'Meine Notizen',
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

## 7. Im Entwicklungsmodus ausführen

Starten wir nun die Anwendung:

```bash
dart run bin/my_notes.dart
```

Sobald du im Terminal `http://localhost:8884` siehst, öffne die Adresse im Browser.

1. Füge eine neue Notiz hinzu und sieh, wie sie ohne Neuladen der Seite in der Liste erscheint.
2. Klicke auf den Titel der Notiz, um zur Detailseite `/note/1` zu wechseln, und teste die Schaltfläche `Text kopieren`.
3. Wechsle über das obere Menü zur Seite `/about`.

Im Entwicklungsmodus wird jede Änderung an einer `.dart`-Datei automatisch kompiliert und lädt den Browser neu.

## 8. Veröffentlichung

Wenn deine Tests abgeschlossen sind, setze in `bin/my_notes.dart` den Wert von `isDebugMode` auf `false` (oder starte die Umgebung in einem Container):

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'Meine Notizen',
    language: 'tr',
  ),
  handle: ...,
);
```

Wenn du die Anwendung anschließend einmal ausführst oder mit Docker startest:

```bash
docker compose up -d --build
```

bereitet Tutisella! folgende Dateien für dich vor:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- `build/static/about/index.html` für die als statisch markierte Seite `/about`
- `.dockerignore`, `Dockerfile` und `docker-compose.yml` im Projektstammverzeichnis

## Zusammenfassung

In diesem Beispiel haben wir die Grundbausteine von Tutisella! in einer einzigen Anwendung kombiniert:

- **Trennung von Server und Client:** `my_notes.dart` verwaltete die Daten, `app.dart` und die Seiten zeichneten die Benutzeroberfläche.
- **Kommunikation:** Formulare sendeten Daten mit `Client.send` an den Server, `Server.read` und `Server.reply` antworteten.
- **Dynamische Seite:** Über `handle` wurde die Anfrage `/note/:id` abgefangen und mit `Server.getPage` befüllt.
- **Fertige Werkzeuge:** `Icons`, `Clipboard`, `Navigator.goPage` und `Toast`-Benachrichtigungen wurden mit jeweils einer Zeile verwendet.