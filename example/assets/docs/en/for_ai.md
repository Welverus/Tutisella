# Tutisella! for AI

Hello! If you have been asked to build a web application using Tutisella!, you are in the right place. This summary guide is prepared so you can quickly see all the features of the framework on a single page.

## 1. What is Tutisella! and Installation

Tutisella! is a full-stack web framework written entirely in Dart that runs on both the server and the browser. It generates HTML/CSS on the server and compiles client Dart code to JavaScript. It does not require Flutter, Node.js, or a separate SDK (Dart SDK `3.14.2`+ is sufficient).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

Recommended project structure:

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

General import: `import 'package:tutisella/tutisella.dart';` (do not import directly from under `src/`). `app.dart` must be in the same directory as the entry file. The default address is `http://localhost:8884`.

## 2. Getting Started (`Tutisella().init`)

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
  seo: const Seo(title: 'My App', description: 'Description', language: 'tr'),
  handle: (request) async => null,
);
```

- Pass the `pages` function itself into `init()`, not the result of `pages()`.
- `isDebugMode: true`: 500 ms file watching, automatic recompilation, live reload via `/_tutisella/version`, and `noindex` for search engines.
- `isDebugMode: false` (or `TUTISELLA_CONTAINER=1`): production mode.
- Other important parameters: `fileUpload`, `generateDocker`, `gzip`, request queue (`RequestQueue`), `onClientLOG`, `onClientError`.

## 3. `Page` and `Block`

Every page is a `Page` object, and every UI element is a `Block` object. When the context is `Block`, Dart dot shorthand (`.h1()`, `.column()`) can be used.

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
        .h1('Welcome!'),
        .p('Tutisella Framework'),
        .button(text: 'Continue', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

Main components:

| Category | Components |
|---|---|
| Layout | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| Text | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| Media | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| Form | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| Button | `.button`, `.submit`, `.reset` |
| List and Table | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| Navigation | `.link`, `.nav`, `.download` |

For custom tags, use `Block(tag: 'section', id: 'hero', contents: [...])`; for reusable parts, write Dart functions returning `Block` or `List<Block>`.

## 4. `Decoration`, `TutisellaTheme` and Responsive Design

With `Decoration`, CSS rules are defined as Dart objects:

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

- Units: `.px()`, `.percent()`, `.vw()`, `.vh()`, and `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)` on pixel-based classes.
- Rich styling tools: `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`.
- Page-wide theme: pass a `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)` object to the `Page.theme` parameter.
- `Page.info` breakpoints: `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`). Also `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`. The server default is assumed to be `1024x768`.

## 5. `Attributes` and Events

HTML attributes and events are provided via `attributes: Attributes(...)` or directly as parameters (`onClick`, `onInput`, etc.) on supporting blocks:

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Username',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('Hovered')),
  ),
  onInput: (details) => print(details.value),
)
```

Via `EventDetails`, `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget`, and `preventDefault()` are available.

## 6. State Management (`setState` and `State`)

- `setState()`: Called without parameters; after Dart variables change, it re-evaluates the page tree and updates the changed DOM nodes.
- `State(id)`: Directly manages a single component with a fixed ID: `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`.

## 7. Routing and `handle`

Add pages to the `pages()` list. Dynamic routes (`/product/:id` -> `data['routeParams']['id']`) are evaluated after static routes.

- Navigation: `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()`, and `.link()`.
- `handle(request)`: Used on the server to return a custom API or dynamic page response. Return `null` to continue normal flow.
- `Server.getPage('/product/123', data: {...})`: Used only inside `handle`; the given path must match the request path. Do not put sensitive information in `data` since it is sent to the browser.

## 8. Server-Client Communication and Security

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

On the server side, `Server.read(request)` (checks method, origin, content type, size, and timeout) and `Server.reply({...})` are used. `TransferException` is available for data transfer errors.

Security and isolation:

- `DependencyCheck`: Scans server and client dependency trees with AST; aborts compilation if `dart:io`, `dart:isolate`, `dart:ffi`, `shelf`, or server modules are detected inside `app.dart`.
- Shared pure constant/model files are specified with `sharedFiles`.
- `Assets.readFile` / `Assets.readJson` only read under `assets/`; paths containing `..`, `.`, `\`, `:` are rejected.

## 9. Multi-Language (`Lang`)

- `assets/lang/<lang>.json` files (`tr.json`, `en.json`...) store a key-value dictionary (`{name}` placeholders are supported).
- When `languages` and `defaultLanguage` are provided in `init()`, URLs automatically receive a `/<lang>/...` prefix, root `/` redirects to the default language, and `sitemap.xml` is generated for each language.
- On client and server: `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`.
- Console language (`systemLanguage`): `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 10. Assets, Imports, Markdown and Code

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`.
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`.
- `Block.markdown(text)` and `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. Session and Storage

- Cookie-based `Session` on the server: `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (perform server verification for authorization).
- IndexedDB-based `TutisellaDB('my_app')` in the browser: `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`.

## 12. Built-in Systems, File Upload and Icons

| Need | API |
|---|---|
| Notification | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Dialog and Modal | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| Clipboard | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| Pickers | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| File upload | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| Icons | `Block.icon`, `Icons`, `IconWeight` |

## 13. Animation and Game Engine

- Transition blocks: `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, and `Motion` for behavior.
- Timeline: `animate()`, `MotionFrame`, `MotionTimeline`.
- 2D game: `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`.

## 14. SEO, Deployment and Debugging

- `Seo`: title, description, canonical URL, favicon, Open Graph, Twitter cards, robots, and JSON-LD (`Tutisella().init()` global, `Page` per-page).
- Outputs: `robots.txt`, `sitemap.xml`, `manifest.json`, static export (`exportStatic: true` -> `build/static/`, static routes only), Docker (`generateDocker`), health check (`/_tutisella/health`).
- Debugging: `print()` calls and errors in the browser are forwarded to the server terminal (`[CLIENT]`) via `/_tutisella/log`; they can be captured with `onClientLOG` and `onClientError`.

## 15. Internal Architecture and Critical Rules for AI

- **Flow:** Server (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, Dart `Zone` for request isolation) and Client (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM diff).
- Do not use Flutter widgets (`BuildContext`, `StatelessWidget`, `StatefulWidget`).
- Do not add `dart:io` or server-specific code inside `app.dart`.
- `Page.builder` is synchronous; do not use `await`, continuous HTTP requests, or timers inside it (do data loading in `handle`, `pageStarted`, or events).
- `setState()` takes no parameters; give a unique fixed ID for `State`.
- Do not store user-specific data in server global variables.
- Do not touch `/_tutisella/` routes or the generated `main.js` file.
- Do not invent an unknown API; check signatures and verify the code with `dart analyze`.
