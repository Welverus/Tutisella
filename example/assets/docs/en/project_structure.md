# Large Project Structure

In small single-page experiments, it is easy to keep all code inside `app.dart`. However, once a project grows and dozens of pages, recurring top menus, footers, and server routes are added, a single file quickly becomes complex.

Tutisella! lets you split your project into clean folders without breaking the boundary between server and client.

## 1. Recommended folder structure

In a growing Tutisella! project, the server side, UI pages, shared schemas, and constants should be separated from one another.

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

## 2. Entry and registration files

### `my_app.dart`

Holds only the server configuration, language list, `handle` routes, and the `Tutisella().init(...)` call. No page or block rendering code goes here.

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

Exports the theme definition and page list. It is the central file where all pages are gathered into a single `pages()` function.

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

## 3. Reusable components with schemas

You can write top menus, footers, cards, or modal dialogs that appear on multiple pages as small functions under `app/schemas/`.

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

When using it inside a page, you only need to call the function. For schemas that return multiple blocks, you can insert them with the spread operator as `...bottomBar()`.

## 4. Pages and handlers

Each page is written in its own file as a function that returns a `Page`.

- Files inside `app/pages/` are also compiled for the browser. Therefore, `dart:io`, database drivers, or secret API keys must never appear here.
- Files inside `server/handles/` are imported only by `my_app.dart`. Database queries, `Assets.readFile(...)` reads, or `Session` checks are performed here, and the result is passed to the page with `Server.getPage(path, data: ...)`.

## 5. Constants and shared files

Pure constant lists needed by both the server and the client (such as `langs.dart`) can be kept in a separate `constants/` folder.

However, if the same file is imported by both `my_app.dart` (or `server/`) and `app.dart` (or `app/`), the security check stops it as a conflicting file. If you really have a safe constant file that both need to read, you must explicitly declare it with `sharedFiles`.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. Common mistakes

**I accidentally imported a file under `server/` from a page file.**
The compiler stops the build to prevent leaking to the client. Establish data flow between the server handler and the page with `Server.getPage(..., data: ...)` or `Client.send(...)` instead of `import`.

**I used `Page.info` in a schema, but it did not update when the screen grew.**
Define the schema as a function and read the `Page.info` value fresh during the page's `builder` call.

**I moved `app.dart` to another folder and the project will not open.**
During compilation, Tutisella! looks for `app.dart` next to the entry point. You can split subpages into as many folders as you want, but the `app.dart` file must remain next to the main entry file.

## Summary

| Folder / File | Role | Where does it run? |
|---|---|---|
| `bin/my_app.dart` | Server startup and route matching | Server only |
| `bin/server/handles/` | Business logic, data preparation, authorization | Server only |
| `bin/app.dart` | Theme and `pages()` registration point | Server and client |
| `bin/app/pages/` | Page definitions | Server and client |
| `bin/app/schemas/` | Shared UI components | Server and client |
| `bin/constants/` | Constant values (`sharedFiles` may be required) | As needed |
