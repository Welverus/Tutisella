# Example Project

In this section, we will build a small yet real **Notebook** web application from scratch, run it in development mode, and then deploy it to production.

Our application will have the following features:

- Listing notes, adding new notes, and deleting notes on the home page
- A separate detail page for each note at `/note/:id` with copy-to-clipboard support
- An About page at `/about` ready for static export
- A shared theme, header bar, notifications (`Toast`), and deployment with Docker

## 1. Creating the project

Open the terminal, create a new Dart project, and add the `tutisella` package.

```bash
dart create -t console my_notes
cd my_notes
dart pub add tutisella
```

The file structure we will aim for is as follows:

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

## 2. Creating the shared header bar

First, let's write the top navigation bar that we will use across all pages. Create the `bin/app/components/header.dart` file.

```dart
import 'package:tutisella/tutisella.dart';

Block appHeader() {
  return .nav(
    label: 'Main Navigation',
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
                  .strong('My Notebook'),
                ],
              ),
            ],
          ),
          .row(
            gap: .px(16),
            contents: [
              .link('/', text: 'Notes'),
              .link('/about', text: 'About'),
            ],
          ),
        ],
      ),
    ],
  );
}
```

## 3. Writing the home page

On the home page, we will list the notes coming from the server. The user will be able to add a new note via a form or delete an existing note. Create the `bin/app/pages/home_page.dart` file.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

List<Map<String, dynamic>>? localNotes;

Page homePage() {
  return Page(
    path: '/',
    seo: const Seo(
      title: 'My Notebook',
      description: 'A simple notebook built with Tutisella.',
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
              .h1('My Notes'),
              .form(
                onSubmit: (details) async {
                  details.preventDefault();
                  final title = State('note-title').getValue()?.trim() ?? '';
                  final body = State('note-body').getValue()?.trim() ?? '';
                  if (title.isEmpty) {
                    showWarningToast('Note title cannot be empty.');
                    State('note-title').focus();
                    return;
                  }
                  final response = await Client.send('/api/notes/add', {
                    'title': title,
                    'body': body,
                  });
                  if (response == null || response['ok'] != true) {
                    showErrorToast('Failed to add note.');
                    return;
                  }
                  localNotes = (response['notes'] as List)
                      .map((e) => Map<String, dynamic>.from(e as Map))
                      .toList();
                  State('note-title').setValue('');
                  State('note-body').setValue('');
                  setState();
                  showSuccessToast('Note added.');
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
                      .formLabel('Title', forId: 'note-title'),
                      .inputText(
                        id: 'note-title',
                        placeholder: 'Example: Shopping list',
                        isRequired: true,
                      ),
                      .formLabel('Content', forId: 'note-body'),
                      .textarea(
                        id: 'note-body',
                        placeholder: 'Write details here...',
                        rows: 3,
                      ),
                      .submit('Add Note'),
                    ],
                  ),
                ],
              ),
              if (notes.isEmpty)
                .p('No notes have been added yet.')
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
                                showInfoToast('Note deleted.');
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

## 4. Writing the detail and About pages

Let's write the `/note/:id` page that opens when a note is clicked. Create the `bin/app/pages/note_detail_page.dart` file.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page noteDetailPage() {
  return Page(
    path: '/note/:id',
    seo: const Seo(
      title: 'Note Detail',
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
                .h2('Note not found.'),
                .link('/', text: 'Back to home page'),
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
              .p(body.isEmpty ? 'No description provided for this note.' : body),
              .row(
                gap: .px(10),
                contents: [
                  .button(
                    contents: [
                      .icon(Icons.copy, size: 16),
                      .span('Copy Text'),
                    ],
                    onClick: (details) async {
                      final ok = await Clipboard.copy('$title\n\n$body');
                      if (ok) {
                        showSuccessToast('Copied to clipboard.');
                      }
                    },
                  ),
                  .button(
                    decoration: Decoration(
                      backgroundColor: Color(0x262626),
                    ),
                    contents: [
                      .icon(Icons.arrowLeft, size: 16),
                      .span('Go Back'),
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

Now let's write a simple About page to demonstrate static export. Create the `bin/app/pages/about_page.dart` file.

```dart
import 'package:tutisella/tutisella.dart';
import '../components/header.dart';

Page aboutPage() {
  return Page(
    path: '/about',
    exportStatic: true,
    seo: const Seo(
      title: 'About',
      description: 'Information about the My Notebook app.',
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
            .h1('About'),
            .p('This app was built solely using Dart and Tutisella!.'),
          ],
        ),
      ),
    ],
  );
}
```

## 5. Theme and page registration (app.dart)

Let's gather the pages and the shared theme inside `bin/app.dart`.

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

> To apply the theme on every page, add `import '../../app.dart';` to the corresponding page files (`home_page.dart`, `note_detail_page.dart`, `about_page.dart`) and pass the `theme: appTheme` parameter inside `Page(...)`.

## 6. Writing the server and routing (my_notes.dart)

Open `bin/my_notes.dart` and update its contents as shown below.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

final List<Map<String, dynamic>> notes = [
  {'id': '1', 'title': 'Welcome', 'body': 'This is your first sample note.'},
];
int nextId = 2;

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    seo: const Seo(
      siteUrl: 'https://ornek.com',
      siteName: 'My Notebook',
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

## 7. Running in development mode

Now let's run the application:

```bash
dart run bin/my_notes.dart
```

When you see `http://localhost:8884` in the terminal, open it in your browser.

1. Add a new note and see it appear in the list without a page reload.
2. Click the note's title to navigate to the `/note/1` detail page and try the `Copy Text` button.
3. Navigate to the `/about` page from the top menu.

Every `.dart` change you make in development mode is automatically compiled and refreshes the browser.

## 8. Deploying to production

When your testing is done, set `isDebugMode` to `false` in `bin/my_notes.dart` (or launch the environment with a container):

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
  systemLanguage: .trTR,
  seo: const Seo(
    siteUrl: 'https://seninalanadin.com',
    siteName: 'My Notebook',
    language: 'tr',
  ),
  handle: ...,
);
```

Then, when you run the app once or bring it up with Docker:

```bash
docker compose up -d --build
```

Tutisella! will have prepared the following files for you:
- `build/main.js`, `build/manifest.json`, `build/robots.txt`, `build/sitemap.xml`
- `build/static/about/index.html` for the statically marked `/about` page
- `.dockerignore`, `Dockerfile`, and `docker-compose.yml` in the project root

## Summary

In this example, we combined the core pieces of Tutisella! into a single application:

- **Server and client separation:** `my_notes.dart` managed the data, while `app.dart` and the pages rendered the interface.
- **Communication:** Forms sent data to the server with `Client.send`, and `Server.read` and `Server.reply` handled the responses.
- **Dynamic page:** The `/note/:id` request was intercepted via `handle` and populated with `Server.getPage`.
- **Built-in utilities:** `Icons`, `Clipboard`, `Navigator.goPage`, and `Toast` notifications were used in single lines.
