# Struktur großer Projekte

Bei kleinen einseitigen Experimenten ist es einfach, den gesamten Code in `app.dart` zu halten. Wenn das Projekt jedoch wächst und Dutzende Seiten, wiederkehrende Navigationsleisten, Fußzeilen und Serverrouten hinzukommen, wird eine einzelne Datei schnell unübersichtlich.

Tutisella! ermöglicht es dir, dein Projekt in saubere Ordner aufzuteilen, ohne die Grenze zwischen Server und Client zu verletzen.

## 1. Empfohlene Ordnerstruktur

In einem wachsenden Tutisella!-Projekt sollten Serverseite, UI-Seiten, gemeinsame Schemas und Konstanten voneinander getrennt werden.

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

## 2. Einstiegs- und Registrierungsdateien

### `my_app.dart`

Enthält ausschließlich die Serverkonfiguration, die Sprachliste, die `handle`-Weiterleitungen und den Aufruf `Tutisella().init(...)`. Code zum Zeichnen von Seiten oder Blöcken gehört hier nicht hinein.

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

Exportiert die Theme-Definition und die Seitenliste. Sie ist die zentrale Datei, in der alle Seiten in einer einzigen Funktion `pages()` zusammengeführt werden.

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

## 3. Wiederverwendbare Komponenten mit Schemas (schemas)

Kopfzeilen, Fußzeilen, Karten oder modale Fenster, die auf mehreren Seiten erscheinen, kannst du als kleine Funktionen unter `app/schemas/` schreiben.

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

Wenn du sie innerhalb einer Seite verwendest, genügt ein einfacher Funktionsaufruf. Schemas, die mehrere Blöcke zurückgeben, kannst du mit dem Spread-Operator in der Form `...bottomBar()` einfügen.

## 4. Seiten (pages) und Handler (handles)

Jede Seite wird in einer eigenen Datei als Funktion geschrieben, die eine `Page` zurückgibt.

- Dateien in `app/pages/` werden auch für den Browser kompiliert. Daher dürfen hier niemals `dart:io`, Datenbanktreiber oder geheime API-Schlüssel enthalten sein.
- Dateien in `server/handles/` werden ausschließlich von `my_app.dart` importiert. Datenbankabfragen, Lesevorgänge mit `Assets.readFile(...)` oder `Session`-Prüfungen finden hier statt, und das Ergebnis wird über `Server.getPage(path, data: ...)` an die Seite gesendet.

## 5. Konstanten und geteilte Dateien

Reine Konstantenlisten, die sowohl der Server als auch der Client benötigen (wie `langs.dart`), können in einem separaten Ordner `constants/` abgelegt werden.

Wenn jedoch dieselbe Datei sowohl von `my_app.dart` (oder `server/`) als auch von `app.dart` (oder `app/`) importiert wird, stoppt die Sicherheitsprüfung dies als kollidierende Datei. Wenn es eine sichere Konstantendatei gibt, die wirklich von beiden gelesen werden muss, musst du dies ausdrücklich über `sharedFiles` angeben.

```dart
Tutisella().init(
  pages,
  sharedFiles: ['constants/langs.dart'],
);
```

## 6. Häufige Fehler

**Ich habe versehentlich eine Datei unter `server/` aus einer Seitendatei importiert.**
Der Compiler bricht die Kompilierung ab, um ein Durchsickern zum Client zu verhindern. Richte den Datenfluss zwischen Server-Handler und Seite nicht über `import`, sondern über `Server.getPage(..., data: ...)` oder `Client.send(...)` ein.

**Ich habe `Page.info` im Schema verwendet, aber beim Vergrößern des Bildschirms wurde es nicht aktualisiert.**
Definiere das Schema als Funktion und lasse den Wert von `Page.info` während des `builder`-Aufrufs der Seite frisch auslesen.

**Ich habe die Datei `app.dart` in einen anderen Ordner verschoben, das Projekt startet nicht.**
Tutisella! sucht beim Kompilieren neben dem Einstiegspunkt nach der Datei `app.dart`. Du kannst Unterseiten in beliebig viele Ordner aufteilen, aber die Datei `app.dart` muss neben der Haupteinstiegsdatei bleiben.

## Zusammenfassung

| Ordner / Datei | Rolle | Wo wird sie ausgeführt? |
|---|---|---|
| `bin/my_app.dart` | Serverstart und Routenerfassung | Nur Server |
| `bin/server/handles/` | Geschäftslogik, Datenvorbereitung, Autorisierung | Nur Server |
| `bin/app.dart` | Theme- und `pages()`-Registrierungspunkt | Server und Client |
| `bin/app/pages/` | Seitendefinitionen | Server und Client |
| `bin/app/schemas/` | Gemeinsame UI-Bausteine | Server und Client |
| `bin/constants/` | Konstante Werte (`sharedFiles` eventuell erforderlich) | Je nach Bedarf |
