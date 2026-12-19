# Tutisella! für KI

Hallo! Wenn du gebeten wurdest, eine Webanwendung mit Tutisella! zu entwickeln, bist du hier genau richtig. Diese kompakte Anleitung wurde erstellt, damit du alle Funktionen des Frameworks schnell auf einer Seite überblicken kannst.

## 1. Was ist Tutisella! und Installation

Tutisella! ist ein vollständig in Dart geschriebenes Full-Stack-Webframework, das sowohl auf der Server- als auch auf der Browserseite läuft. Auf dem Server erzeugt es HTML/CSS, und den clientseitigen Dart-Code kompiliert es nach JavaScript. Flutter, Node.js oder ein separates SDK sind nicht erforderlich (das Dart SDK `3.14.2`+ reicht aus).

```bash
dart create -t console my_app
cd my_app
dart pub add tutisella
dart run bin/my_app.dart
```

Empfohlene Projektstruktur:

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

Allgemeiner Import: `import 'package:tutisella/tutisella.dart';` (importiere nicht direkt aus `src/`). `app.dart` muss sich im selben Verzeichnis wie die Einstiegsdatei befinden. Die Standardadresse lautet `http://localhost:8884`.

## 2. Einstieg (`Tutisella().init`)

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
  seo: const Seo(title: 'Meine App', description: 'Beschreibung', language: 'tr'),
  handle: (request) async => null,
);
```

- Übergib `pages` als Funktion an `init()`, nicht das Ergebnis `pages()`.
- `isDebugMode: true`: 500 ms Dateiüberwachung, automatische Neukompilierung, Live-Reload über `/_tutisella/version` und `noindex` für Suchmaschinen.
- `isDebugMode: false` (oder `TUTISELLA_CONTAINER=1`): Produktionsmodus.
- Weitere wichtige Parameter: `fileUpload`, `generateDocker`, `gzip`, Anfragewarteschlange (`RequestQueue`), `onClientLOG`, `onClientError`.

## 3. `Page` und `Block`

Jede Seite ist ein `Page`-Objekt, jedes UI-Element ein `Block`-Objekt. Wenn der Kontext `Block` ist, kann die Dart-Dot-Shorthand-Syntax (`.h1()`, `.column()`) verwendet werden.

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
        .h1('Willkommen!'),
        .p('Tutisella Framework'),
        .button(text: 'Weiter', onClick: (_) => Navigator.goPage('/about')),
      ],
    ),
  ],
);
```

Wichtigste Komponenten:

| Kategorie | Komponenten |
|---|---|
| Layout | `.row`, `.column`, `.stack`, `.positioned`, `.wrap`, `.grid`, `.center`, `.spacer`, `.sizedBox` |
| Text | `.h1`–`.h6`, `.p`, `.span`, `.strong`, `.code`, `.pre`, `.rich`, `.markdown` |
| Medien | `.image`, `.video`, `.audio`, `.icon`, `.svg`, `.canvas`, `.iframe` |
| Formular | `.form`, `.inputText`, `.password`, `.email`, `.checkbox`, `.select`, `.textarea` |
| Schaltfläche | `.button`, `.submit`, `.reset` |
| Liste und Tabelle | `.ordered`, `.unordered`, `.item`, `.listView`, `.table`, `.tableRow`, `.tableCell`, `.tableHeader` |
| Navigation | `.link`, `.nav`, `.download` |

Für benutzerdefinierte Tags verwende `Block(tag: 'section', id: 'hero', contents: [...])`, für wiederverwendbare Teile schreibe Dart-Funktionen, die `Block` oder `List<Block>` zurückgeben.

## 4. `Decoration`, `TutisellaTheme` und Responsives Design

Mit `Decoration` werden CSS-Regeln als Dart-Objekte definiert:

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

- Maßeinheiten: `.px()`, `.percent()`, `.vw()`, `.vh()` sowie `.pxResponsive(isDesktop: ..., isTablet: ..., isMobile: ...)` bei pixelbasierten Klassen.
- Umfangreiche Styling-Werkzeuge: `Colors`, `Gradient`, `ScrollBar`, `boxShadow`, `backdropFilter`, `transition`, `transform`, `copyWith()`, `merge()`.
- Globales Seitenthema: Übergib ein `TutisellaTheme(background: ..., primary: ..., surface: ..., textColor: ..., colorScheme: .dark)`-Objekt an den Parameter `Page.theme`.
- `Page.info`-Breakpoints: `isMobile` (`<768`), `isTablet` (`768..1023`), `isDesktop` (`>=1024`). Außerdem `width`, `height`, `isPortrait`, `isBrowser`, `isDebugMode`, `isStatic`, `path`, `queryParameters`, `prefersDarkMode`, `seo`. Als Server-Standardwert wird `1024x768` angenommen.

## 5. `Attributes` und Ereignisse

HTML-Attribute und Ereignisse werden über `attributes: Attributes(...)` oder bei unterstützten Blöcken direkt als Parameter (`onClick`, `onInput` usw.) übergeben:

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Benutzername',
  attributes: Attributes(
    onMouseEnter: HtmlOnMouseEnter((_) => print('Darüber')),
  ),
  onInput: (details) => print(details.value),
)
```

Über `EventDetails` stehen `value`, `checked`, `key`, `clientX`, `clientY`, `target`, `currentTarget` und `preventDefault()` zur Verfügung.

## 6. Zustandsverwaltung (`setState` und `State`)

- `setState()`: Wird ohne Parameter aufgerufen; wertet den Seitenbaum neu aus, nachdem sich Dart-Variablen geändert haben, und aktualisiert die geänderten DOM-Knoten.
- `State(id)`: Steuert eine einzelne Komponente mit fester ID direkt: `setText()`, `setValue()`, `getValue()`, `getText()`, `setVisible()`, `setDecoration()`, `setAttributes()`, `setContents()`, `setBlock()`, `setChecked()`, `setEnabled()`, `addContent()`, `removeContent()`, `getWidth()`, `getHeight()`, `focus()`, `blur()`, `remove()`, `reset()`.

## 7. Routing und `handle`

Füge Seiten zur Liste `pages()` hinzu. Dynamische Routen (`/product/:id` -> `data['routeParams']['id']`) werden nach statischen Routen ausgewertet.

- Navigation: `Navigator.goPage()`, `replacePage()`, `backPage()`, `forwardPage()`, `reloadPage()`, `preloadPage()`, `clearPageCache()` und `.link()`.
- `handle(request)`: Wird verwendet, um auf dem Server benutzerdefinierte API- oder dynamische Seitenantworten zurückzugeben. Gib `null` zurück, um mit dem normalen Ablauf fortzufahren.
- `Server.getPage('/product/123', data: {...})`: Wird nur innerhalb von `handle` verwendet; die angegebene Adresse muss mit der Anfrageadresse übereinstimmen. Da `data` an den Browser gesendet wird, dürfen dort keine vertraulichen Informationen abgelegt werden.

## 8. Server-Client-Kommunikation und Sicherheit

```dart
final result = await Client.send('/api/hello', {'name': 'JeaFriday'});
```

Auf der Serverseite werden `Server.read(request)` (prüft Methode, Herkunft, Inhaltstyp, Größe und Zeitlimit) und `Server.reply({...})` verwendet. Für Datenübertragungsfehler steht `TransferException` zur Verfügung.

Sicherheit und Isolation:

- `DependencyCheck`: Durchsucht Server- und Client-Abhängigkeitsbäume per AST; werden in `app.dart` `dart:io`, `dart:isolate`, `dart:ffi`, `shelf` oder Servermodule erkannt, wird die Kompilierung abgebrochen.
- Gemeinsame reine Konstanten-/Modelldateien werden über `sharedFiles` angegeben.
- `Assets.readFile` / `Assets.readJson` lesen nur unterhalb von `assets/`; Pfade mit `..`, `.`, `\`, `:` werden abgelehnt.

## 9. Mehrsprachigkeit (`Lang`)

- Die Dateien `assets/lang/<sprache>.json` (`tr.json`, `en.json`...) enthalten ein Schlüssel-Wert-Wörterbuch (`{name}`-Platzhalter werden unterstützt).
- Wenn in `init()` `languages` und `defaultLanguage` angegeben sind, erhalten Adressen automatisch das Präfix `/<sprache>/...`, die Wurzel `/` leitet auf die Standardsprache weiter und `sitemap.xml` wird für jede Sprache erzeugt.
- Auf Client und Server: `Lang.current`, `Lang.defaultCode`, `Lang.supported`, `Lang.get('key')`, `Lang.set('en')`.
- Konsolensprache (`systemLanguage`): `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 10. Assets, Importe, Markdown und Code

- `Assets.get('logo.png')`, `await Assets.readFile('...')`, `await Assets.readJson('...')`.
- `Page.imports`: `Import.googleFont('Ubuntu Mono')`, `Import.css('/assets/style.css')`, `Import.js('/assets/script.js')`.
- `Block.markdown(text)` und `Block.code(source, decoration: Decoration(highlightLanguage: 'dart'))`.

## 11. Sitzung und Speicherung

- Cookie-basiertes `Session` auf dem Server: `Session.setSession()`, `Session.getSession()`, `Session.removeSession()` (führe bei der Autorisierung eine Servervalidierung durch).
- IndexedDB-basiertes `TutisellaDB('my_app')` im Browser: `add()`, `get()`, `getBox()`, `contains()`, `remove()`, `removeBox()`, `clear()`.

## 12. Integrierte Systeme, Datei-Upload und Symbole

| Bedarf | API |
|---|---|
| Benachrichtigung | `showToast`, `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Dialog und Modal | `showDialog`, `closeDialog`, `showModal`, `modalButton`, `closeModal` |
| Zwischenablage | `Clipboard.copy`, `Clipboard.paste`, `Clipboard.clear` |
| Auswähler | `showColorPicker`, `showDatePicker`, `showTimePicker`, `showDateTimePicker`, `showDateRangePicker`, `showNumberPicker`, `showItemPicker`, `showMultiItemPicker`, `showDurationPicker`, `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Datei-Upload | `pickFile`, `FileUpload` (`onAuthorize`, `onApprove`, `onAccess`), `FileRules` |
| Symbole | `Block.icon`, `Icons`, `IconWeight` |

## 13. Animation und Spiel-Engine

- Übergangsblöcke: `animatedOpacity`, `animatedScale`, `animatedRotation`, `animatedSlide`, `animatedContainer`, für das Verhalten `Motion`.
- Zeitleiste: `animate()`, `MotionFrame`, `MotionTimeline`.
- 2D-Spiel: `gameSurface()`, `startGame()`, `GameLoop`, `PhysicsWorld`, `PhysicsBody`, `ParticleEmitter`.

## 14. SEO, Bereitstellung und Debugging

- `Seo`: Titel, Beschreibung, kanonische URL, Favicon, Open Graph, Twitter-Karten, Robots und JSON-LD (`Tutisella().init()` global, `Page` seitenbezogen).
- Ausgaben: `robots.txt`, `sitemap.xml`, `manifest.json`, statischer Export (`exportStatic: true` -> `build/static/`, nur statische Routen), Docker (`generateDocker`), Zustandsprüfung (`/_tutisella/health`).
- Debugging: `print()` und Fehler im Browser werden über `/_tutisella/log` an das Serverterminal (`[CLIENT]`) weitergeleitet; sie können mit `onClientLOG` und `onClientError` abgefangen werden.

## 15. Interne Architektur und kritische Regeln für KIs

- **Ablauf:** Server (`Shelf` -> `RequestQueue` -> `SessionMiddleware` -> `Server.dispatch` -> `Page.find` -> `Block.toHTML`, Dart `Zone` zur Anfrageisolation) und Client (`DependencyCheck` -> `Dart->JS` -> `initClient` -> `initReactiveClient` -> DOM-Diff).
- Verwende keine Flutter-Widgets (`BuildContext`, `StatelessWidget`, `StatefulWidget`).
- Füge in `app.dart` kein `dart:io` und keinen serverspezifischen Code ein.
- `Page.builder` ist synchron; verwende darin kein `await`, keine laufenden HTTP-Anfragen und keine Timer (lade Daten in `handle`, `pageStarted` oder in Ereignissen).
- `setState()` ist parameterlos; vergib für `State` eine eindeutige feste ID.
- Speichere keine benutzerspezifischen Daten in globalen Servervariablen.
- Taste die Pfade `/_tutisella/` und die generierte Datei `main.js` nicht an.
- Erfinde keine unbekannten APIs; überprüfe Signaturen und validiere den Code mit `dart analyze`.
