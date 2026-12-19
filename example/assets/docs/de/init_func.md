# Startfunktion

Der Einstiegspunkt einer Dart-Anwendung ist die Funktion `main()`. In Tutisella!-Anwendungen erstellen wir innerhalb dieser Funktion ein `Tutisella`-Objekt und rufen die Methode `init()` auf.

Die Methode `init()` übernimmt zahlreiche Aufgaben, von der Konfiguration der Anwendung über das Kompilieren des Client-Codes bis hin zum Starten des HTTP-Servers und der Verwaltung eingehender Anfragen.

In diesem Abschnitt schauen wir uns die Parameter von `init()` sowie die Abläufe beim Starten der Anwendung genauer an.

## 1. Anwendung starten

Der einfachste Weg, eine Tutisella!-Anwendung zu starten, sieht wie folgt aus.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(pages);
}
```

Bei dieser Verwendung nutzt Tutisella! für alle Konfigurationsoptionen die Standardwerte.

Während der Entwicklung empfehlen wir jedoch meist die folgende Konfiguration.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

`init()` ist eine asynchrone Methode, die `Future<void>` zurückgibt. Wenn du den Abschluss des Startvorgangs abwarten möchtest, kannst du `await` verwenden.

```dart
Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

[Quellcode ansehen | Tutisella-Klasse und init-Methode](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Init-Parameter

Die Definition der Methode `init()` im Quellcode lautet wie folgt.

```dart
Future<void> init(
  List<Page> Function() pages, {
  PrintLang systemLanguage = PrintLang.enEN,
  List<String> languages = const [],
  String? defaultLanguage,
  bool iWorkJustDesign = false,
  bool isDebugMode = false,
  List<String> sharedFiles = const [],
  Seo seo = const Seo(),
  Map<String, dynamic> manifestData = const {},
  bool generateDocker = true,
  String? dockerImage,
  FileUpload? fileUpload,
  int maxConcurrentRequests = 100,
  int maxQueuedRequests = 1000,
  Duration requestQueueTimeout = const Duration(seconds: 5),
  bool gzipEnabled = true,
  int gzipLevel = 6,
  int gzipMinSize = 1024,
  FutureOr<Response?> Function(Request request)? handle,
  Function(String e)? onClientError,
  Function(String log)? onClientLOG,
})
```

Nur der erste dieser Parameter ist erforderlich. Die übrigen Parameter lassen sich je nach den Anforderungen der Anwendung konfigurieren.

| Parameter | Standard | Aufgabe |
|---|---|---|
| `pages` | Erforderlich | Funktion, die die Seiten der Anwendung bereitstellt. |
| `systemLanguage` | `.enEN` | Legt die Sprache der Systemmeldungen fest. |
| `languages` | `[]` | Unterstützte Anwendungssprachen. Eine leere Liste deaktiviert mehrsprachiges Routing. |
| `defaultLanguage` | `null` | Standardsprache der Anwendung. Fehlt sie oder wird sie nicht unterstützt, wird die erste Sprache der Liste verwendet. |
| `iWorkJustDesign` | `false` | Ältere Konfigurationsoption zur Wiederverwendung des vorherigen Builds. |
| `isDebugMode` | `false` | Steuert den Entwicklungsmodus. |
| `sharedFiles` | `[]` | Legt die Dateien fest, die zwischen Server und Client geteilt werden dürfen. |
| `seo` | `Seo()` | Bestimmt die globale SEO-Konfiguration der Anwendung. |
| `manifestData` | `{}` | Passt das Manifest der Webanwendung an. |
| `generateDocker` | `true` | Steuert die Generierung der Docker-Konfigurationsdateien. |
| `dockerImage` | `null` | Legt das Basis-Docker-Image fest. |
| `fileUpload` | `null` | Konfiguriert das Datei-Upload-System. |
| `maxConcurrentRequests` | `100` | Legt die Anzahl gleichzeitig verarbeitbarer Anfragen fest. |
| `maxQueuedRequests` | `1000` | Legt die Anzahl der Anfragen fest, die in der Warteschlange warten können. |
| `requestQueueTimeout` | `5 Sekunden` | Bestimmt, wie lange eine Anfrage in der Warteschlange warten darf. |
| `gzipEnabled` | `true` | Steuert die Gzip-Komprimierung. |
| `gzipLevel` | `6` | Legt die Komprimierungsstufe fest. |
| `gzipMinSize` | `1024` | Legt die minimale Antwortgröße in Bytes für die Komprimierung fest. |
| `handle` | `null` | Wird zur Verarbeitung eingehender HTTP-Anfragen verwendet. |
| `onClientError` | `null` | Fängt vom Client gemeldete Fehler ab. |
| `onClientLOG` | `null` | Fängt weitere vom Client übermittelte Protokolleinträge ab. |

## 3. Die Funktion pages

Der erste Parameter der Methode `init()` hat folgenden Typ.

```dart
List<Page> Function() pages
```

Dieser Ausdruck steht für eine Funktion, die keine Parameter entgegennimmt und `List<Page>` zurückgibt.

In `app.dart` kann sie wie folgt definiert werden.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      .h1('Startseite'),
    ],
  ),
  Page(
    path: '/about',
    builder: (data) => [
      .h1('Über uns'),
    ],
  ),
];
```

Hier gibt es ein wichtiges Detail zu beachten.

```dart
Tutisella().init(pages);
```

Die obige Verwendung ist korrekt.

```dart
Tutisella().init(pages());
```

Diese Verwendung hingegen führt zu einem Typkonflikt.

| Ausdruck | Typ |
|---|---|
| `pages` | `List<Page> Function()` |
| `pages()` | `List<Page>` |

Der Ausdruck `pages` steht für die Funktion selbst, während `pages()` die Liste repräsentiert, die beim Ausführen der Funktion entsteht.

Tutisella! erhält die Funktion selbst, um die Seitenliste bei Bedarf neu erzeugen zu können.

Daher solltest du innerhalb von `pages()` Vorgänge vermeiden, die nur einmal ausgeführt werden sollen, wie etwa den Aufbau einer Datenbankverbindung oder das Erstellen von Dateien.

Außerdem importiert Tutisella! beim Kompilieren des Client-Codes die Datei `app.dart` aus dem Verzeichnis der Einstiegsdatei und verwendet die darin enthaltene Funktion `pages`. Daher sind Name und Speicherort dieser Datei sowie der Name der Funktion wichtig.

[Dart | Funktionen und Funktionstypen](https://dart.dev/language/functions)

[Quellcode ansehen | Client-Compiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

## 4. Entwicklungs- und Produktionsmodus

Tutisella! verfügt über zwei grundlegende Betriebsmodi. Welcher Modus verwendet wird, bestimmt der Parameter `isDebugMode`.

### Entwicklungsmodus

```dart
Tutisella().init(
  pages,
  isDebugMode: true,
);
```

Wenn der Entwicklungsmodus aktiviert ist, überwacht Tutisella! Änderungen an den Dart-Dateien im Projekt.

Sobald eine Änderung erkannt wird, wird der Client-Code neu kompiliert. Ist die Kompilierung erfolgreich, erkennt der Browser die neue Version und lädt die Seite neu.

Dieser Mechanismus wird **Live Reload** genannt.

Tutisella! prüft alle 500 Millisekunden auf Dateiänderungen.

Damit Änderungen an serverseitigem `handle`, an der `init()`-Konfiguration oder an anderem Servercode wirksam werden, musst du die Anwendung neu starten.

### Produktionsmodus

```dart
Tutisella().init(
  pages,
  isDebugMode: false,
);
```

Der Produktionsmodus ist der Standardbetriebsmodus. Der Client-Code wird kompiliert, die Bereitstellungsdateien werden vorbereitet und, sofern aktiviert, werden statische Seitenausgaben erzeugt.

| Eigenschaft | Entwicklungsmodus | Produktionsmodus |
|---|---|---|
| `isDebugMode` | `true` | `false` |
| Serveradresse | `127.0.0.1` | `0.0.0.0` |
| Port | `8884` | `8884` |
| JavaScript-Kompilierung | Ja | Ja |
| Automatische Neukompilierung | Ja | Nein |
| Live Reload | Ja | Nein |
| Generierung statischer Seiten | Nein | Optional |
| Generierung von Docker-Dateien | Nein | Optional |
| Erzwungenes `noindex` | Ja | Nein |

Die Adresse `0.0.0.0` sorgt dafür, dass der Server auf allen verfügbaren IPv4-Netzwerkschnittstellen lauscht. Daher hängt die Erreichbarkeit der Anwendung über das Netzwerk im Produktionsmodus von deiner Firewall- und Netzwerkkonfiguration ab.

### iWorkJustDesign

```dart
iWorkJustDesign: true,
```

Dieser Parameter ist im aktuellen Quellcode weiterhin vorhanden. In der aktuellen Implementierung ist die Wiederverwendung des vorherigen JavaScript-Builds aus Sicherheitsgründen jedoch nicht zulässig.

Selbst wenn der Parameter aktiviert ist, wird im Produktionsmodus ein neuer Build erstellt.

[Quellcode ansehen | DebugCompiler](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart)

## 5. Systemsprache

`systemLanguage` legt fest, in welcher Sprache die von Tutisella! erzeugten Systemmeldungen angezeigt werden.

```dart
Tutisella().init(
  pages,
  systemLanguage: PrintLang.trTR,
);
```

Folgende Sprachoptionen stehen zur Verfügung.

| Wert | Sprache |
|---|---|
| `PrintLang.trTR` | Türkisch |
| `PrintLang.enEN` | Englisch |

Dank der kontextabhängigen Kurzschreibweise von Dart kannst du den Wert auch wie folgt angeben.

```dart
systemLanguage: .trTR,
```

Dieser Parameter wirkt sich auf Build-Meldungen, Warnungen, Fehlermeldungen und weitere unterstützte Systemprotokolle aus.

Die Inhaltssprache deiner Website kannst du wiederum über den Parameter `language` der Klasse `Seo` festlegen.

## 6. SEO- und Manifest-Konfiguration

Tutisella! ermöglicht es dir, gemeinsame SEO-Informationen für alle Seiten der Anwendung direkt über `init()` zu definieren.

```dart
Tutisella().init(
  pages,
  seo: const Seo(
    siteUrl: 'https://example.com',
    siteName: 'Meine Bibliothek',
    title: 'Meine Bibliothek',
    description: 'Meine persönliche Büchersammlung.',
    language: 'tr',
    locale: 'tr_TR',
    author: 'JeaFriday',
    favicon: '/assets/images/favicon.png',
    faviconType: 'image/png',
  ),
);
```

Die hier definierten Angaben bilden die globale SEO-Konfiguration der Anwendung.

Verfügt eine einzelne Seite über eigene SEO-Angaben, führt Tutisella! die globale Konfiguration mit der Seitenkonfiguration zusammen. Auf Seitenebene definierte Werte haben Vorrang.

### Manifest

Das Webanwendungs-Manifest ist ein JSON-Dokument, das Browsern Informationen wie Name, Symbole, Startadresse und Darstellungsform der Anwendung bereitstellt.

```dart
Tutisella().init(
  pages,
  manifestData: {
    'name': 'Meine Bibliothek',
    'short_name': 'Bibliothek',
    'start_url': '/',
    'display': 'standalone',
    'background_color': '#FFFFFF',
    'theme_color': '#171717',
  },
);
```

Tutisella! erzeugt die grundlegenden Werte für das Manifest aus der SEO-Konfiguration. Werte, die du in `manifestData` angibst, überschreiben die entsprechenden Standardfelder.

Während des Startvorgangs werden automatisch folgende Dateien erstellt.

```text
build/
├── main.js
├── manifest.json
├── robots.txt
└── sitemap.xml
```

| Datei | Aufgabe |
|---|---|
| `main.js` | Enthält den kompilierten Dart-Code, der im Browser ausgeführt wird. |
| `manifest.json` | Enthält die Manifest-Informationen der Webanwendung. |
| `robots.txt` | Enthält Regeln für Suchmaschinen-Crawler. |
| `sitemap.xml` | Enthält die Seitenadressen, die Suchmaschinen bereitgestellt werden. |

[Quellcode ansehen | SEO-Konfiguration](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/seo.dart)

[Quellcode ansehen | Erstellung der Bereitstellungsdateien](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/deployment_files.dart)

## 7. SharedFiles und Abhängigkeitsprüfung

In Tutisella!-Anwendungen kann Dart-Code in zwei verschiedenen Laufzeitumgebungen eingesetzt werden.

- Dart-Code, der auf dem Server läuft.
- Dart-Code, der in JavaScript kompiliert wird und im Browser läuft.

Die Ressourcen, auf die diese beiden Umgebungen zugreifen können, unterscheiden sich voneinander. Wird beispielsweise eine auf dem Server genutzte Datenbankverbindung oder ein geheimer API-Schlüssel in den Client-Code eingebunden, kann dies zu einem schwerwiegenden Sicherheitsproblem führen.

Tutisella! analysiert während der Kompilierung die Abhängigkeiten von Server und Client und erkennt unzulässige gemeinsame Dateinutzungen.

Dennoch möchtest du manche Dateien möglicherweise in beiden Umgebungen verwenden.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   └── database.dart
└── shared/
    └── book.dart
```

Nehmen wir etwa an, dass `book.dart` ein Datenmodell enthält, das wir sowohl auf dem Server als auch auf dem Client verwenden möchten.

```dart
class Book {
  final String title;
  final String author;

  const Book({
    required this.title,
    required this.author,
  });
}
```

Wir können die gemeinsame Nutzung dieser Datei zwischen beiden Umgebungen ausdrücklich erlauben.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Dateipfade werden relativ zum Verzeichnis aufgelöst, in dem sich die Einstiegsdatei der Anwendung befindet.

Du solltest sicherstellen, dass die zu `sharedFiles` hinzugefügten Dateien für die Ausführung im Browser geeignet sind und keine sensiblen Daten enthalten.

[Quellcode ansehen | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 8. Anfragewarteschlange und Parallelität

An einen Webserver können viele HTTP-Anfragen gleichzeitig gesendet werden. Um den Ressourcenverbrauch des Servers zu steuern, verfügt Tutisella! über einen Warteschlangen-Mechanismus für Anfragen.

```dart
Tutisella().init(
  pages,
  maxConcurrentRequests: 100,
  maxQueuedRequests: 1000,
  requestQueueTimeout: const Duration(seconds: 5),
);
```

Bei dieser Konfiguration verarbeitet der Server höchstens 100 Anfragen gleichzeitig.

Ist die Verarbeitungskapazität ausgeschöpft, werden neue Anfragen in die Warteschlange eingereiht. In der Warteschlange können maximal 1000 Anfragen warten.

Ist die Warteschlange voll oder überschreitet die Wartezeit einer Anfrage 5 Sekunden, gibt der Server die Antwort `503 Service Unavailable` zurück.

```text
Eingehende HTTP-Anfragen
         │
         ▼
  Verarbeitungskapazität
         │
    ┌────┴────┐
    │         │
  Frei       Voll
    │         │
    ▼         ▼
Verarbeiten In Warteschlange
              │
         ┌────┴────┐
         │         │
     Kapazität   Zeit abgelaufen
       frei      oder Warteschlange voll
         │         │
         ▼         ▼
    Verarbeiten   503
```

`requestQueueTimeout` begrenzt ausschließlich die Zeit, die in der Warteschlange verbracht wird. Die gesamte Ausführungszeit einer bereits gestarteten Anfrage wird dadurch nicht begrenzt.

Diese Werte kannst du entsprechend der CPU-Leistung des Servers, des verfügbaren Arbeitsspeichers und der von der Anwendung ausgeführten Aufgaben festlegen.

[Quellcode ansehen | RequestQueue](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/request_queue.dart)

## 9. Gzip-Komprimierung

Gzip ist ein Komprimierungsverfahren, mit dem die Größe der über HTTP übertragenen Daten verringert wird.

In Tutisella! ist es standardmäßig aktiviert.

```dart
Tutisella().init(
  pages,
  gzipEnabled: true,
  gzipLevel: 6,
  gzipMinSize: 1024,
);
```

| Parameter | Beschreibung |
|---|---|
| `gzipEnabled` | Aktiviert oder deaktiviert die Komprimierung. |
| `gzipLevel` | Legt die Komprimierungsstufe fest. |
| `gzipMinSize` | Legt die minimale Antwortgröße für die Komprimierung fest. |

Inhalte wie HTML, CSS, JavaScript, JSON, XML und SVG eignen sich für die Komprimierung.

Bevor Tutisella! eine Antwort komprimiert, prüft es die Gzip-Unterstützung des Browsers, den Inhaltstyp, die Antwortgröße sowie verschiedene HTTP-Header.

In der Standardkonfiguration werden beispielsweise Antworten unter 1024 Bytes nicht komprimiert. Auch Anfragen mit Cookies oder Autorisierungs-Headern werden von der Komprimierung ausgenommen.

[Quellcode ansehen | GzipMiddleware](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/gzip.dart)

## 10. HTTP-Anfragen und Client-Protokolle

Über `init()` kannst du eingehende Anfragen an den Server sowie vom Client übermittelte Protokolleinträge abfangen.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    if (request.url.path == 'api/status') {
      return Server.reply({
        'online': true,
      });
    }

    return null;
  },
  onClientError: (error) {
    print('Client-Fehler: $error');
  },
  onClientLOG: (log) {
    print('Client-Protokoll: $log');
  },
);
```

### handle

Ermöglicht die Verarbeitung eingehender HTTP-Anfragen auf Anwendungsebene. Über diese Funktion kannst du Seiten generieren, API-Antworten zurückgeben und Benutzerautorisierungen durchführen.

### onClientError

Ermöglicht das Abfangen von Fehlern, die über das Client-Protokollsystem von Tutisella! an den Server gemeldet werden.

### onClientLOG

Ermöglicht das Abfangen weiterer Protokolleinträge außer Fehlern, die vom Client an den Server gesendet werden.

Mit diesen Funktionen kannst du dein eigenes Protokollierungssystem aufbauen oder deine Anwendung an einen externen Fehlerverfolgungsdienst anbinden.

## 11. Docker- und Datei-Upload-Konfiguration

Tutisella! kann die Konfigurationsdateien, die zum Ausführen der Anwendung in einer Docker-Umgebung erforderlich sind, automatisch erstellen.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
);
```

Unter passenden Bedingungen werden im Produktionsmodus die folgenden Dateien erstellt.

```text
my_app/
├── .dockerignore
├── Dockerfile
└── docker-compose.yml
```

Tutisella! überschreibt keine bereits vorhandenen Docker-Konfigurationsdateien.

Standardmäßig wird ein Docker-Image ausgewählt, das zur verwendeten Dart-SDK-Version passt. Auf Wunsch kannst du das Basis-Image selbst festlegen.

```dart
Tutisella().init(
  pages,
  generateDocker: true,
  dockerImage: 'dart:3.14.2-sdk',
);
```

Wenn du nicht möchtest, dass Docker-Dateien automatisch erstellt werden, kannst du den Parameter `generateDocker` auf `false` setzen.

### FileUpload

Der Parameter `fileUpload` wird verwendet, um den integrierten Mechanismus von Tutisella! zum Hochladen und Ausliefern von Dateien zu konfigurieren.

Da der Standardwert `null` ist, ist das Datei-Upload-System zunächst deaktiviert.

Dieser Parameter akzeptiert ein `FileUpload`-Objekt. Das Upload-Verzeichnis und die Zugriffsregeln werden über diese Klasse konfiguriert.

[Quellcode ansehen | FileUpload](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/file_upload_server.dart)

## 12. Wie funktioniert Init im Hintergrund?

Wenn wir `Tutisella().init()` aufrufen, wird eine Reihe von Vorbereitungsschritten ausgeführt.

Diesen Ablauf können wir vereinfacht wie folgt darstellen.

```text
main()
  │
  └── Tutisella().init()
          │
          ├── Systemsprache festlegen
          ├── Konfigurationswerte validieren
          ├── Anfragewarteschlange erstellen
          ├── SEO-Konfiguration vorbereiten
          ├── Statische Ressourcen vorbereiten
          ├── Datei-Upload-System starten
          ├── Build-ID generieren
          ├── Abhängigkeiten prüfen
          ├── Client-Code in JavaScript kompilieren
          ├── Bereitstellungsdateien erstellen
          ├── Bei Bedarf statische Seiten generieren
          ├── HTTP-Anfrage-Handler vorbereiten
          ├── Sitzungsverwaltung konfigurieren
          ├── Gzip-Komprimierung konfigurieren
          └── HTTP-Server starten
```

Sobald der Startvorgang erfolgreich abgeschlossen ist, beginnt die Anwendung auf Port `8884` Anfragen zu bedienen.

Darüber hinaus stellt Tutisella! eine integrierte Health-Check-Adresse bereit, mit der du prüfen kannst, ob der Server läuft.

```text
http://localhost:8884/_tutisella/health
```

Wenn der Server läuft, liefert eine `GET`-Anfrage an diese Adresse folgende Antwort.

```text
OK
```

Diese Adresse eignet sich insbesondere für Docker-Health-Checks und Server-Monitoring-Systeme.

[Quellcode ansehen | Tutisella!-Startalgorithmus](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L24-L256)

## 13. Beispiel für eine Startkonfiguration

Fassen wir einen Teil der kennengelernten Funktionen zusammen und erstellen eine Startkonfiguration für eine Bibliotheksanwendung.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

Future<void> main() async {
  await Tutisella().init(
    pages,

    // Allgemeine Konfiguration
    systemLanguage: .trTR,
    isDebugMode: true,

    // SEO
    seo: const Seo(
      siteName: 'Meine Bibliothek',
      title: 'Meine Bibliothek',
      description: 'Meine persönliche Büchersammlung.',
      language: 'tr',
      locale: 'tr_TR',
    ),

    // Manifest
    manifestData: {
      'name': 'Meine Bibliothek',
      'short_name': 'Bibliothek',
      'theme_color': '#171717',
    },

    // Anfrageverwaltung
    maxConcurrentRequests: 100,
    maxQueuedRequests: 1000,
    requestQueueTimeout: const Duration(seconds: 5),

    // Komprimierung
    gzipEnabled: true,
    gzipLevel: 6,
    gzipMinSize: 1024,

    // HTTP-Anfragen
    handle: (request) async {
      if (request.url.path == 'api/status' &&
          request.method == 'GET') {
        return Server.reply({
          'online': true,
        });
      }

      return null;
    },

    // Client-Protokolle
    onClientError: (error) {
      print('Client-Fehler: $error');
    },
    onClientLOG: (log) {
      print('Client-Protokoll: $log');
    },
  );
}
```

Du musst nicht in jeder Anwendung all diese Parameter definieren. Tutisella! stellt für ungenutzte Optionen Standardwerte bereit.

Bei der Entwicklung einer kleineren Anwendung kannst du mit den Parametern `pages`, `isDebugMode` und `systemLanguage` beginnen und bei wachsenden Anforderungen auf die weiteren Konfigurationsoptionen zurückgreifen.