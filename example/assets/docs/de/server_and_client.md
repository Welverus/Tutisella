# Server- und Client-Kommunikation

Wenn wir mit Tutisella! eine Anwendung entwickeln, schreiben wir sowohl den Server- als auch den Client-Code in der Programmiersprache Dart. Dieser Code wird jedoch in unterschiedlichen Laufzeitumgebungen und mit unterschiedlichen Berechtigungen ausgeführt.

Der Server kann sich mit der Datenbank verbinden, auf das Dateisystem zugreifen und private API-Schlüssel verwenden. Der Client hingegen läuft im Browser des Nutzers und ist für die Verwaltung der Benutzeroberfläche verantwortlich.

Die Grenzen dieser beiden Laufzeitumgebungen richtig zu verstehen, ist für die Entwicklung einer sicheren und wartbaren Tutisella!-Anwendung äußerst wichtig.

In diesem Abschnitt schauen wir uns an, wie Client-Code kompiliert wird, wie Server und Client miteinander kommunizieren und wie vertrauliche Informationen geschützt werden sollten.

## 1. Was sind Server und Client?

Eine der in Webanwendungen weit verbreiteten Architekturen wird **Client-Server-Architektur** (englisch **Client-Server Architecture**) genannt.

In dieser Architektur fordert der Client einen Dienst an, während der Server diese Anfrage auswertet und eine passende Antwort erstellt.

```text
┌─────────────────────┐
│       Client        │
│                     │
│  Benutzeroberfläche │
│  Browser-Ereignisse │
│  DOM-Verwaltung     │
└──────────┬──────────┘
           │
           │ HTTP-Anfrage
           ▼
┌─────────────────────┐
│       Server        │
│                     │
│  Datenbank          │
│  Autorisierung      │
│  Geschäftslogik     │
└──────────┬──────────┘
           │
           │ HTTP-Antwort
           ▼
        Client
```

Innerhalb von Tutisella! lassen sich die Verantwortlichkeiten dieser beiden Umgebungen wie folgt einordnen.

| Vorgang | Server | Client |
|---|---|---|
| Das erste HTML-Dokument erstellen | Ja | Nein |
| Die Benutzeroberfläche neu auswerten | Ja | Ja |
| Auf Schaltflächenklicks reagieren | Nein | Ja |
| Direkt mit der Datenbank auf dem Server verbinden | Ja | Nein |
| Private API-Schlüssel speichern | Ja | Nein |
| Den Browserverlauf verwalten | Nein | Ja |
| Auf das Dateisystem des Servers zugreifen | Ja | Nein |
| Benutzerberechtigungen überprüfen | Ja | Nicht vertrauenswürdig |
| Auf IndexedDB-Daten im Browser zugreifen | Nein | Ja |

**Du solltest immer berücksichtigen, dass Code, der auf der Client-Seite ausgeführt wird, vom Nutzer eingesehen, verändert und nachgeahmt werden kann.**

## 2. Die Funktionsarchitektur von Tutisella!

Beim Erstellen eines Tutisella!-Projekts sind wir auf folgende Dateistruktur gestoßen.

```text
my_app/
├── bin/
│   ├── my_app.dart
│   └── app.dart
├── assets/
└── pubspec.yaml
```

Hier übernehmen zwei verschiedene Dart-Dateien wichtige Aufgaben.

### my_app.dart

Dies ist der serverseitige Einstiegspunkt der Anwendung.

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

Diese Datei wird auf der Dart VM ausgeführt.

Datenbankverbindungen, Serverdienste, benutzerdefinierte Konfigurationen und die Verwaltung von HTTP-Anfragen können über diese Datei organisiert werden.

### app.dart

Dies ist die Datei, die die Seiten und die Benutzeroberfläche der Anwendung definiert.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Hallo Welt!'),
      Block.button(
        text: 'Klicken',
        onClick: (details) {
          print('Schaltfläche wurde geklickt.');
        },
      ),
    ],
  ),
];
```

Hier gibt es ein sehr wichtiges Detail.

**`app.dart` wird sowohl vom Server als auch vom Client verwendet.**

Der Server verwendet die Seitendefinitionen in dieser Datei, um das HTML-Dokument zu erstellen. Der Client hingegen nutzt die zu JavaScript kompilierte Version derselben Seitendefinitionen, um Interaktionen auf der Oberfläche zu steuern.

```text
                  app.dart
                     │
          ┌──────────┴──────────┐
          ▼                     ▼
      Dart VM              JavaScript
          │                     │
          ▼                     ▼
   HTML-Erstellung        DOM-Verwaltung
   Seitenerstellung       Ereignisverwaltung
   Server-Operationen     UI-Aktualisierung
```

Daher müssen `app.dart` und alle Abhängigkeiten, die in die Client-Kompilierung einfließen, für die Ausführung im Browser geeignet sein.

## 3. Wie wird Client-Code kompiliert?

Nehmen wir an, wir starten die Tutisella!-Anwendung mit folgendem Befehl.

```bash
dart run bin/my_app.dart
```

Die Funktion `main()` wird ausgeführt und die Methode `Tutisella().init()` wird aufgerufen.

Während dieses Vorgangs startet Tutisella! seinen eigenen Kompilierungsprozess, um die JavaScript-Datei zu erzeugen, die auf der Client-Seite verwendet wird.

Die Client-Kompilierung von Tutisella! wird von der Funktion `compileClient()` durchgeführt.

### Schritt 1 | Auffinden der Datei app.dart

Tutisella! ermittelt zunächst das Verzeichnis, in dem sich die Einstiegsdatei der Anwendung befindet.

Im Quellcode wird dies wie folgt umgesetzt.

```dart
final directory = File.fromUri(Platform.script).parent;
final app = File("${directory.path}/app.dart");
```

Anschließend wird geprüft, ob die Datei `app.dart` existiert.

Falls diese Datei nicht gefunden wird, wird der Kompilierungsvorgang abgebrochen.

Das ist der Grund, warum sich `app.dart` im selben Verzeichnis wie die Einstiegsdatei befinden muss.

### Schritt 2 | Erstellen einer temporären Einstiegsdatei

Damit Dart-Code zu JavaScript kompiliert werden kann, wird ein Einstiegspunkt für den Client benötigt.

Tutisella! erstellt diesen Einstiegspunkt automatisch.

Der vereinfachte Inhalt der erstellten temporären Datei sieht wie folgt aus.

```dart
import 'package:tutisella/client.dart';

import '../app.dart';

void main() {
  initClient(
    pages,
    buildId: '...',
  );
}
```

Hier wird `my_app.dart`, die Server-Einstiegsdatei der Anwendung, nicht importiert.

Die Client-Kompilierung erfolgt über `app.dart` und die von ihr benötigten Abhängigkeiten.

### Schritt 3 | Überprüfung der Abhängigkeiten

Vor der Kompilierung untersucht Tutisella! die Dateiabhängigkeiten auf Server- und Client-Seite.

Dabei wird versucht, Bibliotheken zu erkennen, die für die Client-Umgebung ungeeignet sind, sowie nicht zulässige gemeinsam genutzte Dateien zu identifizieren.

Diesen Vorgang schauen wir uns in den folgenden Abschnitten genauer an.

### Schritt 4 | Erzeugen der JavaScript-Ausgabe

Wenn die Abhängigkeitsprüfung erfolgreich abgeschlossen ist, wird der JavaScript-Compiler des Dart SDK ausgeführt.

Die vereinfachte Befehlsentsprechung des von Tutisella! ausgeführten Vorgangs lautet wie folgt.

```bash
dart compile js main.dart -o main.js
```

Nach Abschluss der Kompilierung wird überprüft, dass sich die Quelldateien während des Kompilierens nicht verändert haben, und die bestätigte Ausgabe wird an folgenden Speicherort verschoben.

```text
build/
└── main.js
```

Du musst diese Schritte nicht manuell ausführen. Tutisella! verwaltet den gesamten Prozess automatisch.

[Quellcode ansehen | compileClient](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart)

[Dart | JavaScript-Kompilierungsvorgänge](https://dart.dev/tools/dart-compile)

## 4. Welcher Code wird an den Browser gesendet?

Stellen wir uns vor, wir haben folgende Projektstruktur.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── database.dart
│   ├── authentication.dart
│   └── configuration.dart
└── app/
    ├── home_page.dart
    ├── profile_page.dart
    └── components/
        └── profile_card.dart
```

Nehmen wir an, unsere Server-Einstiegsdatei hat folgende Abhängigkeiten.

```dart
// my_app.dart

import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/database.dart';
import 'server/authentication.dart';
import 'server/configuration.dart';
```

Unsere Datei `app.dart` hingegen verwendet folgende Abhängigkeiten.

```dart
// app.dart

import 'package:tutisella/tutisella.dart';

import 'app/home_page.dart';
import 'app/profile_page.dart';
```

In diesem Fall sieht die Abhängigkeitsbeziehung im Allgemeinen wie folgt aus.

```text
my_app.dart
├── server/database.dart
├── server/authentication.dart
├── server/configuration.dart
└── app.dart
    ├── app/home_page.dart
    └── app/profile_page.dart
        └── app/components/profile_card.dart
```

Der Client-Compiler wertet die über `app.dart` erreichbaren und für den Client ausgewählten Abhängigkeiten aus.

| Datei | Im Umfang der Client-Kompilierung? |
|---|---|
| `my_app.dart` | Nein |
| `server/database.dart` | Nein |
| `server/authentication.dart` | Nein |
| `server/configuration.dart` | Nein |
| `app.dart` | Ja |
| `app/home_page.dart` | Ja |
| `app/profile_page.dart` | Ja |
| `app/components/profile_card.dart` | Ja |

Diese Tabelle gilt für die oben aufgebaute Abhängigkeitsstruktur.

Dass sich eine Datei in einem Verzeichnis namens `server` befindet, bietet für sich genommen keine Sicherheit. Entscheidend ist, von welchem Code die Datei importiert wird.

Beispielsweise ist folgende Verwendung fehlerhaft.

```dart
// app.dart

import 'server/database.dart';
```

Ebenso kann eine indirekte Abhängigkeit ein Problem verursachen.

```text
app.dart
└── profile_page.dart
    └── profile_card.dart
        └── database.dart
```

Selbst wenn `app.dart` die Datei `database.dart` nicht direkt importiert, wird sie über die Abhängigkeitskette erreicht.

## 5. DependencyCheck und Sicherheitsprüfung

Um das Risiko zu verringern, dass serverspezifischer Code versehentlich in die Client-Kompilierung aufgenommen wird, verwendet Tutisella! einen Mechanismus zur Abhängigkeitsprüfung namens `DependencyCheck`.

Dieser Mechanismus analysiert Dart-Quellcode mithilfe des AST.

### Was ist ein AST?

AST ist die Abkürzung für **Abstract Syntax Tree**, was sich ins Deutsche als abstrakter Syntaxbaum übersetzen lässt.

Er ermöglicht die strukturelle Darstellung von Quellcode, der in einer Programmiersprache geschrieben wurde.

Betrachten wir zum Beispiel folgenden Dart-Code.

```dart
import 'database.dart';

void main() {
  connectDatabase();
}
```

Eine stark vereinfachte AST-Darstellung dieses Codes kann man sich wie folgt vorstellen.

```text
CompilationUnit
├── ImportDirective
│   └── database.dart
└── FunctionDeclaration
    ├── main
    └── MethodInvocation
        └── connectDatabase
```

Während der Abhängigkeitsprüfung untersucht Tutisella! insbesondere die folgenden Dart-Direktiven.

- `import`
- `export`
- `part`
- Bedingte Importe und Exporte

Nach dieser Analyse werden Abhängigkeitslisten für den Server und den Client erstellt.

```text
Server-Abhängigkeiten
         │
         ├── database.dart
         ├── authentication.dart
         └── book.dart
                   │
                   └── Gemeinsame Abhängigkeit
                   │
Client-Abhängigkeiten
         │
         ├── book.dart
         ├── home_page.dart
         └── profile_page.dart
```

Tutisella! vergleicht die beiden Abhängigkeitslisten unter Berücksichtigung seiner eigenen gemeinsamen Framework-Abhängigkeiten und der erlaubten Dateien.

Wird ein nicht erlaubter Konflikt festgestellt, wird der Kompilierungsvorgang abgebrochen.

Außerdem werden SDK-Bibliotheken geprüft, die auf dem Client nicht verwendet werden können.

Beispielsweise kann die folgende Bibliothek nicht im Client-Code verwendet werden, da sie Zugriff auf das Dateisystem des Servers und Betriebssystemressourcen ermöglicht.

```dart
import 'dart:io';
```

> Die Abhängigkeitsprüfung ist ein unterstützender Sicherheitsmechanismus. Sie kann nicht automatisch erkennen, ob eine Variable ein Passwort oder einen API-Schlüssel enthält. Die Verantwortung für die Speicherung sensibler Daten in der richtigen Umgebung liegt beim Entwickler.

[Quellcode ansehen | DependencyCheck](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## 6. Gemeinsamen Code mit SharedFiles verwenden

In manchen Fällen benötigen wir auf der Server- und der Client-Seite dieselben Datenmodelle oder Hilfsfunktionen.

Betrachten wir beispielsweise die folgende Dart-Klasse, die ein Buch darstellt.

```dart
class Book {
  final String id;
  final String title;
  final String author;

  const Book({
    required this.id,
    required this.title,
    required this.author,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
  };

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
    );
  }
}
```

Nehmen wir an, wir speichern diese Klasse an folgendem Ort.

```text
bin/
├── my_app.dart
├── app.dart
└── shared/
    └── book.dart
```

Diese Datei, die wir sowohl auf der Server- als auch auf der Client-Seite verwenden, können wir über `sharedFiles` freigeben.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'shared/book.dart',
  ],
);
```

Dateipfade werden relativ zum Verzeichnis ausgewertet, in dem sich die Server-Einstiegsdatei befindet.

### Welche Dateien dürfen geteilt werden?

| Dateiinhalt | Zum Teilen geeignet? |
|---|---|
| Datenmodelle | Ja |
| Mathematische Berechnungen | Ja |
| Funktionen zur Datumsformatierung | Ja |
| Allgemeine Validierungsfunktionen | Ja |
| Öffentlich zugängliche konstante Werte | Ja |
| Datenbank-Verbindungsdaten | Nein |
| Private API-Schlüssel | Nein |
| Geheime Schlüssel für Verschlüsselung | Nein |
| Serverspezifische Authentifizierungsdienste | Nein |

Der Parameter `sharedFiles` erlaubt die gemeinsame Nutzung einer Datei. Er verbirgt oder verschlüsselt die Informationen innerhalb der Datei nicht.

Wenn du auf einen Abhängigkeitsfehler stößt, solltest du den Inhalt und die Abhängigkeiten der betreffenden Datei prüfen, bevor du sie direkt zur Liste `sharedFiles` hinzufügst.

## 7. Wie läuft dasselbe Paket in zwei verschiedenen Umgebungen?

Vielleicht ist dir aufgefallen, dass wir sowohl auf der Server- als auch auf der Client-Seite das folgende Paket verwenden.

```dart
import 'package:tutisella/tutisella.dart';
```

Doch wie verwaltet dasselbe Paket Funktionen in zwei völlig unterschiedlichen Laufzeitumgebungen?

Tutisella! nutzt dafür die Funktion **Conditional Exports** von Dart, also bedingte Exporte.

Im Quellcode wird die Klasse `Client` beispielsweise wie folgt exportiert.

```dart
export 'src/utils/network/client_server.dart'
    if (dart.library.js_interop)
        'src/utils/network/client_web.dart';
```

Je nach Kompilierungsumgebung werden unterschiedliche Dateien ausgewählt.

```text
                 Client
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
    Server                   Browser
        │                       │
client_server.dart       client_web.dart
```

Auf der Browser-Seite führt `Client.send()` eine echte HTTP-Anfrage aus.

Die serverseitige Entsprechung hingegen meldet, dass diese Methode nur im Browser verwendet werden kann, und gibt `null` zurück.

Ein ähnlicher Ansatz wird auch bei folgenden Strukturen verwendet.

- `Navigator`
- `State`
- `Session`
- `Assets`
- `TutisellaDB`
- Picker-Systeme
- Animationssysteme

Durch diesen Mechanismus lassen sich über dieselbe Dart-Schnittstelle passende Implementierungen für verschiedene Laufzeitumgebungen auswählen.

[Quellcode ansehen | Bedingte Exporte von Tutisella!](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart)

[Dart | Bedingte Importe und Exporte](https://dart.dev/tools/pub/create-packages#conditionally-importing-and-exporting-library-files)

## 8. Was passiert bei der ersten Seitenanfrage?

Stellen wir uns vor, ein Nutzer besucht unsere Website zum ersten Mal.

```text
http://localhost:8884/profile
```

Der Browser sendet eine HTTP-Anfrage an die entsprechende Adresse.

Der Server wertet die Anfrage aus, findet die passende Seite und führt die Funktion `builder` aus, um das HTML-Dokument zu erstellen.

Dieses Verfahren wird als **Server-Side Rendering (SSR)** bezeichnet.

```text
Browser
    │
    │ GET /profile
    ▼
Tutisella!-Server
    │
    ├── handle()
    ├── Seitenzuordnung
    ├── builder(data)
    ├── Block.toHTML()
    └── HTML-Dokument
            │
            ▼
         Browser
```

Nachdem der Browser das HTML-Dokument erhalten hat, lädt er die darin enthaltene JavaScript-Datei.

```html
<script defer src="/main.js"></script>
```

In der realen Anwendung kann der Dateiadresse auch die Build-ID angehängt werden.

Sobald das JavaScript ausgeführt wird, führt Tutisella! die Initialisierungsschritte auf der Client-Seite durch.

1. Es prüft die Build-IDs des HTML-Dokuments und der JavaScript-Ausgabe.
2. Es liest die vom Server gesendeten Seitendaten aus.
3. Es wertet die Block-Struktur der aktuellen Seite neu aus.
4. Es bindet Ereignis-Listener an die entsprechenden HTML-Elemente.
5. Es startet das Navigationssystem.
6. Falls vorhanden, führt es die Funktion `pageStarted` aus.

Das Interaktivmachen eines auf dem Server erstellten HTML-Dokuments auf der Client-Seite wird allgemein mit dem Begriff **Hydration** beschrieben.

### Warum wird die Builder-Funktion mehrmals ausgeführt?

Schauen wir uns folgendes Beispiel an.

```dart
Page(
  path: '/',
  builder: (data) {
    print('Seite wird erstellt.');

    return [
      Block.h1('Startseite'),
    ];
  },
)
```

Diese Funktion kann sowohl ausgeführt werden, wenn der Server das HTML-Dokument erstellt, als auch, wenn der Client die Oberfläche vorbereitet.

Außerdem kann sie bei `setState()` und bei Seitenwechseln innerhalb der Anwendung erneut ausgewertet werden.

Daher solltest du innerhalb von `builder` Vorgänge mit Nebeneffekten wie die folgenden vermeiden.

- Neue Datensätze in die Datenbank einfügen.
- Einen Zahlungsvorgang starten.
- E-Mails senden.
- Laufend neue Timer erstellen.
- Bei jeder Auswertung eine HTTP-Anfrage senden.

Die Hauptaufgabe der Funktion `builder` besteht darin, aus den vorhandenen Daten die Benutzeroberfläche zu erstellen.

[Quellcode ansehen | Serverseitige HTML-Generierung](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

[Quellcode ansehen | Client-Initialisierungsmechanismus](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart)

[Quellcode ansehen | Reaktiver Client](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)

## 9. Daten vom Server an den Client übertragen

Um Daten, die wir auf dem Server erhalten haben, an eine Seite zu übergeben, können wir die Methode `Server.getPage()` nutzen.

```dart
handle: (request) async {
  if (request.url.path == 'profile') {
    return Server.getPage(
      '/profile',
      data: {
        'username': 'JeaFriday',
        'level': 15,
      },
    );
  }

  return null;
},
```

Anschließend können wir diese Daten in `app.dart` verwenden.

```dart
Page(
  path: '/profile',
  builder: (data) => [
    Block.h1(data['username']),
    Block.p('Stufe: ${data['level']}'),
  ],
)
```

Doch wie werden diese Daten zwischen Server und Client übertragen?

Tutisella! wandelt das an die Seite übergebene Objekt `data` zunächst in das JSON-Format um.

```dart
final json = jsonEncode(data);
```

Danach wendet es eine UTF-8- und Base64-Kodierung an.

```dart
final encodedData = base64Encode(
  utf8.encode(json),
);
```

Der erhaltene Wert wird in den Abschnitt `head` des HTML-Dokuments eingefügt.

```html
<meta
  name="tutisella-page-data"
  content="..."
>
```

Beim Starten des Clients werden diese Daten ausgelesen, die Kodierungen dekodiert und wieder in ein Dart-`Map`-Objekt umgewandelt.

```dart
final data = jsonDecode(
  utf8.decode(
    base64Decode(encodedData),
  ),
);
```

So können Server und Client die Oberfläche auf Grundlage derselben Seitendaten aufbauen.

### Ist Base64 sicher?

**Base64 ist ein Kodierungsverfahren. Es bietet keine kryptografische Vertraulichkeit.**

An den Browser gesendete Base64-Daten können leicht dekodiert werden.

Die folgende Verwendung verursacht ein ernsthaftes Sicherheitsproblem.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'geheimes-passwort',
    'privateApiKey': 'geheimer-schluessel',
  },
);
```

Selbst wenn du in `builder` nur den Wert `username` anzeigst, werden die übrigen Felder in das HTML-Dokument aufgenommen.

Daher solltest du nur die Felder senden, die der Client wirklich benötigt.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': user.username,
    'profileImage': user.profileImage,
  },
);
```

Außerdem müssen die gesendeten Daten in das JSON-Format konvertierbar sein.

## 10. Mit Client.send eine Anfrage an den Server senden

Nachdem der Nutzer die Seite besucht hat, muss möglicherweise erneut mit dem Server kommuniziert werden.

Zum Beispiel:

- Den Lagerbestand eines Produkts abfragen.
- Benutzerdaten aktualisieren.
- Ein Buch zu den Favoriten hinzufügen.
- Eine Benutzeranmeldung durchführen.
- Suchergebnisse abrufen.

Tutisella! bietet für diese Vorgänge drei zentrale Methoden.

| Methode | Laufzeitumgebung | Aufgabe |
|---|---|---|
| `Client.send()` | Client | Sendet JSON-Daten an den Server. |
| `Server.read()` | Server | Validiert die HTTP-Anfrage und liest die Daten. |
| `Server.reply()` | Server | Erstellt eine Antwort im JSON-Format. |

Der Kommunikationsablauf gestaltet sich wie folgt.

```text
Client                             Server
   │                                  │
   │ Client.send()                    │
   │─────────────────────────────────►│
   │          HTTP POST               │
   │                                  │
   │                          Server.read()
   │                                  │
   │                          Verarbeitung
   │                                  │
   │                         Server.reply()
   │◄─────────────────────────────────│
   │          JSON-Antwort            │
   │                                  │
   ▼                                  ▼
UI aktualisieren
```

### Client.send()

```dart
final result = await Client.send(
  '/api/books/find',
  {
    'id': '42',
  },
);
```

Dieser Vorgang sendet eine HTTP-`POST`-Anfrage an denselben Ursprung.

Der Anfragetext liegt im JSON-Format vor.

```json
{
  "id": "42"
}
```

Tutisella! erstellt die erforderlichen HTTP-Header automatisch.

```http
Content-Type: application/json; charset=utf-8
Accept: application/json
X-Tutisella-Request: 1
```

### Server.read()

Die beim Server eingehende Anfrage kann innerhalb von `handle` gelesen werden.

```dart
final data = await Server.read(request);

if (data == null) return null;

final id = data['id'];
```

`Server.read()` gibt `null` zurück, wenn die Validierung fehlschlägt. Tutisella! bereitet die entsprechende Fehlerantwort automatisch vor.

### Server.reply()

Wird verwendet, um das Ergebnis des auf dem Server ausgeführten Vorgangs an den Client zu senden.

```dart
return Server.reply({
  'success': true,
  'title': 'Çalıkuşu',
});
```

Auf der Client-Seite wird eine erfolgreiche Antwort als `Map<String, dynamic>` empfangen.

```dart
if (result != null) {
  print(result['title']);
}
```

Bei fehlgeschlagenen HTTP-Antworten, Verbindungsfehlern oder ungültigen JSON-Antworten protokolliert `Client.send()` den Fehler und gibt `null` zurück.

[Quellcode ansehen | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

[Quellcode ansehen | Server.read und Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

## 11. Praxisbeispiel: Lagerbestandsabfrage für ein Buch

Stellen wir uns vor, wir entwickeln eine Buchhandels-Anwendung.

Auf dem Server werden der Titel, die Nummer und die im Lager vorhandene Gesamtanzahl eines Buches gespeichert.

Wir möchten, dass der Nutzer erfährt, ob das Buch auf Lager ist. Wie viele Exemplare sich jedoch im Lager befinden, ist eine unternehmensinterne Information.

Anhand dieses Beispiels schauen wir uns den Datenaustausch zwischen Server und Client an.

### Server | my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const book = (
  id: '42',
  title: 'Çalıkuşu',
  stock: 7,
);

Future<void> main() async {
  await Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}

Future<Response?> handleRequest(Request request) async {
  if (request.url.path.isEmpty) {
    if (request.method != 'GET' &&
        request.method != 'HEAD') {
      return Response(
        405,
        headers: {'Allow': 'GET, HEAD'},
      );
    }

    return Server.getPage(
      '/',
      data: {
        'id': book.id,
        'title': book.title,
      },
    );
  }

  if (request.url.path != 'api/stock') {
    return null;
  }

  final body = await Server.read(request);

  if (body == null) return null;

  final id = body['id'];

  if (id is! String || id.isEmpty) {
    return Server.reply(
      {'error': 'Ungültige Buchnummer.'},
      statusCode: 400,
    );
  }

  if (id != book.id) {
    return Server.reply(
      {'error': 'Buch nicht gefunden.'},
      statusCode: 404,
    );
  }

  return Server.reply({
    'available': book.stock > 0,
  });
}
```

### Client | app.dart

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1(data['title'] as String),

      Block.button(
        text: 'Lagerbestand prüfen',
        onClick: (details) async {
          final result = await Client.send(
            '/api/stock',
            {
              'id': data['id'],
            },
          );

          if (result == null) {
            State('status').setText(
              'Lagerbestandsinformation konnte nicht abgerufen werden.',
            );

            return;
          }

          State('status').setText(
            result['available'] == true
                ? 'Auf Lager.'
                : 'Nicht auf Lager.',
          );
        },
      ),

      Block.p(
        '',
        id: 'status',
      ),
    ],
  ),
];
```

### Den Datenfluss untersuchen

Wenn der Nutzer die Startseite besucht, sendet der Server folgende Seitendaten.

```json
{
  "id": "42",
  "title": "Çalıkuşu"
}
```

Wenn der Nutzer auf die Schaltfläche zur Lagerbestandsabfrage klickt, sendet der Client folgende Daten.

```json
{
  "id": "42"
}
```

Der Server wertet den bei ihm gespeicherten Lagerbestand aus.

```dart
book.stock > 0
```

Anschließend sendet er nur das Ergebnis des Vorgangs an den Client.

```json
{
  "available": true
}
```

In diesem Beispiel haben wir eine bewusste Trennung zwischen den Informationen, über die der Server verfügt, und den Informationen, auf die der Client zugreifen darf, geschaffen.

| Information | Server | Client |
|---|---|---|
| Buchnummer | `42` | `42` |
| Buchtitel | Çalıkuşu | Çalıkuşu |
| Lagerbestand | `7` | Nicht gesendet |
| Verfügbarkeit | `true` | `true` |

In einer realen Anwendung kann anstelle der Variable `book` ein Datensatz aus der Datenbank verwendet werden. Das Grundprinzip der Kommunikation bleibt unverändert.

## 12. Wie sollten wir vertrauliche Informationen speichern?

Bei der Entwicklung einer Anwendung benötigst du möglicherweise vertrauliche Informationen wie die folgenden.

- Benutzername und Passwort für die Datenbank
- Private API-Schlüssel
- Zugangsdaten für E-Mail-Dienste
- Schlüssel für Zahlungssysteme
- Signier- und Verschlüsselungsschlüssel

Diese Informationen dürfen nicht in die Client-Kompilierung aufgenommen werden.

### Fehlerhafte Verwendung

```dart
// app.dart

const apiKey = 'PRIVATE_API_KEY';
```

Wenn dieser Wert in einem Vorgang auf der Client-Seite verwendet wird, kann er in die JavaScript-Ausgabe aufgenommen werden.

Auch die Deklaration der Variable als privat löst dieses Problem nicht.

```dart
const _apiKey = 'PRIVATE_API_KEY';
```

Das Zeichen `_` in Dart sorgt für eine Zugriffsbeschränkung auf Bibliotheksebene. Es garantiert nicht die Geheimhaltung eines Wertes innerhalb der kompilierten Anwendung.

### Umgebungsvariablen des Servers verwenden

Vertrauliche Informationen kannst du aus der Laufzeitumgebung des Servers beziehen.

```dart
// server/configuration.dart

import 'dart:io';

class ServerConfig {
  static String? get apiKey {
    return Platform.environment['PRIVATE_API_KEY'];
  }
}
```

Diese Datei darfst du ausschließlich auf der Server-Seite verwenden.

```dart
// my_app.dart

import 'server/configuration.dart';
```

Bevor du einen Dienstaufruf ausführst, kannst du die erforderliche Konfiguration prüfen.

```dart
final apiKey = ServerConfig.apiKey;

if (apiKey == null || apiKey.isEmpty) {
  return Server.reply(
    {'error': 'Dienst nicht verfügbar.'},
    statusCode: 503,
  );
}
```

Der Client meldet dem eigenen Server den Vorgang, den er ausführen möchte. Der Server kommuniziert unter Verwendung des erforderlichen privaten Schlüssels mit dem externen Dienst und sendet dem Client nur das Ergebnis, das geteilt werden darf.

```text
Browser
    │
    │ Verarbeitungsanfrage
    ▼
Tutisella!-Server
    │
    │ Privater API-Schlüssel
    ▼
Externer Dienst
    │
    │ Dienstantwort
    ▼
Tutisella!-Server
    │
    │ Teilbares Ergebnis
    ▼
Browser
```

[Dart | Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)

### Auf das Verzeichnis Assets achten

Das Verzeichnis `assets` in einem Tutisella!-Projekt enthält öffentlich zugängliche Ressourcen, die an den Browser ausgeliefert werden.

```text
assets/
├── images/
├── fonts/
├── docs/
└── config.json
```

Beispielsweise kann über folgende Adresse auf die Datei `config.json` zugegriffen werden.

```text
http://localhost:8884/assets/config.json
```

Daher solltest du keine privaten Konfigurationsdateien, Datenbank-Backups, `.env`-Dateien oder geheimen Schlüssel im Verzeichnis `assets` speichern.

Dass du eine Datei nur auf dem Server mit `Assets.readFile()` oder `Assets.readJson()` liest, macht diese Datei nicht privat.

## 13. Daten vom Client nicht blind vertrauen

Eines der wichtigsten Sicherheitsprinzipien bei der Kommunikation zwischen Server und Client ist die Validierung aller vom Client eingehenden Daten.

Stellen wir uns vor, in einer Shopping-Anwendung wird folgende Anfrage gesendet.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'price': 500,
    'quantity': 1,
  },
);
```

Der Nutzer kann diese aus dem Browser gesendete Anfrage verändern.

Ein Server, der die Richtigkeit der Preisangabe allein anhand des vom Client gesendeten Wertes akzeptiert, kann Transaktionen mit falschen Preisen durchführen.

Ein besserer Ansatz ist, dass der Client lediglich das gewünschte Produkt und die Menge mitteilt.

```dart
await Client.send(
  '/api/purchase',
  {
    'productId': '42',
    'quantity': 1,
  },
);
```

Der Server wiederum führt die folgenden Schritte selbst aus.

1. Er authentifiziert den Nutzer.
2. Er sucht das entsprechende Produkt in der Datenbank.
3. Er prüft die Gültigkeit der angeforderten Menge.
4. Er bezieht den aktuellen Preis aus einer vertrauenswürdigen Datenquelle.
5. Er prüft den Lagerbestand.
6. Er berechnet den Gesamtbetrag.
7. Er prüft die Berechtigung des Nutzers für den Vorgang.
8. Wenn die erforderlichen Bedingungen erfüllt sind, führt er den Vorgang aus.

Dasselbe Prinzip gilt auch für Benutzerrollen und Zugriffsberechtigungen.

```dart
if (isAdmin) {
  // Admin-Panel anzeigen
}
```

Eine Verwaltungs-Schaltfläche auf der Client-Seite auszublenden bedeutet nicht, dass der entsprechende Servervorgang für unbefugte Nutzer gesperrt ist.

**Die Autorisierungsentscheidung muss immer vom Server getroffen werden.**

## 14. Kommunikationsprüfungen von Tutisella!

Innerhalb von Tutisella! arbeiten `Client.send()` und `Server.read()` nach bestimmten Kommunikationsregeln.

| Prüfung | Standardverhalten |
|---|---|
| HTTP-Methode | `POST` |
| Inhaltstyp | `application/json` |
| Anfragetext | JSON-Objekt |
| Größenlimit für Client-Anfragen | 1 MiB |
| Leselimit auf dem Server | 1 MiB |
| Client-Zeitlimit | 20 Sekunden |
| Lese-Zeitlimit auf dem Server | 10 Sekunden |
| Anfrageursprung des Clients | Derselbe Ursprung |
| HTTP-Weiterleitungen | Werden von `Client.send()` abgelehnt. |

Einige Validierungsfehler auf der Server-Seite werden durch die folgenden HTTP-Statuscodes ausgedrückt.

| HTTP-Code | Beschreibung |
|---|---|
| `400` | Ungültiges JSON oder ungültige Datenstruktur |
| `403` | Nicht erlaubter Anfrageursprung oder fehlender Anfrage-Header |
| `404` | Der entsprechende Vorgang wurde nicht gefunden |
| `405` | Nicht unterstützte HTTP-Methode |
| `408` | Zeitüberschreitung beim Lesen der Anfrage |
| `413` | Anfragegröße überschreitet das Limit |
| `415` | Nicht unterstützter Inhaltstyp |
| `500` | Unerwarteter Serverfehler |

Diese Prüfungen regeln die Datenübertragung und lehnen bestimmte ungültige Anfragen ab.

Das Vorhandensein des Headers `X-Tutisella-Request` oder die erwartete JSON-Struktur der Anfrage beweist jedoch nicht die Identität des Nutzers.

Authentifizierung, Sitzungsverwaltung, Zugriffsberechtigungen und anwendungsspezifische Datenvalidierung müssen zusätzlich durchgeführt werden.

## 15. Empfohlene Projektarchitektur

Wenn deine Tutisella!-Anwendung wächst, erleichtert die Organisation von Server-, Client- und gemeinsam genutztem Code in verschiedenen Verzeichnissen den Entwicklungsprozess.

```text
my_app/
│
├── bin/
│   ├── my_app.dart
│   ├── app.dart
│   │
│   ├── server/
│   │   ├── configuration.dart
│   │   ├── database.dart
│   │   ├── handle.dart
│   │   ├── authentication.dart
│   │   └── services/
│   │       ├── book_service.dart
│   │       └── user_service.dart
│   │
│   ├── app/
│   │   ├── pages/
│   │   │   ├── home_page.dart
│   │   │   └── profile_page.dart
│   │   ├── components/
│   │   │   └── book_card.dart
│   │   └── services/
│   │       └── book_client.dart
│   │
│   └── shared/
│       └── models/
│           ├── book.dart
│           └── public_user.dart
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── docs/
│
├── build/
└── pubspec.yaml
```

Diese Verzeichnisstruktur ist eine Architekturempfehlung. Tutisella! zwingt dich nicht dazu, alle Unterverzeichnisse der Anwendung genau so zu gliedern.

Wichtig ist, dass die Abhängigkeiten zwischen den Dateien richtig verwaltet werden.

```text
         Server             Client
            │                  │
            │                  │
            └───────┬──────────┘
                    ▼
            Gemeinsamer Code
```

Gemeinsamer Code kann sowohl vom Server als auch vom Client verwendet werden. Code, der zum Client gehört, darf keine serverspezifischen Abhängigkeiten importieren.

## Zusammenfassung

Tutisella! ermöglicht es dir, sowohl Server- als auch Client-Anwendungen in derselben Programmiersprache zu entwickeln. Dennoch besteht zwischen beiden Laufzeitumgebungen eine klare Sicherheitsgrenze.

Bei der Entwicklung einer Tutisella!-Anwendung solltest du die folgenden Prinzipien befolgen.

1. Vergiss nicht, dass die Datei `app.dart` sowohl auf dem Server als auch auf dem Client verwendet wird.
2. Führe serverspezifische Vorgänge in der Einstiegsdatei oder in Server-Modulen aus.
3. Nimm keine geheimen Informationen in Client-Abhängigkeiten auf.
4. Verwende den Parameter `sharedFiles` nur für Dateien, die du bewusst teilen möchtest.
5. Gehe davon aus, dass alle über `Server.getPage()` und `Server.reply()` gesendeten Daten vom Nutzer gelesen werden können.
6. Validiere vom Client eingehende Daten auf der Server-Seite.
7. Triff Authentifizierungs- und Autorisierungsentscheidungen auf dem Server.
8. Lege im Verzeichnis `assets` nur Dateien ab, die geteilt werden dürfen.
9. Nimm keine sensiblen Informationen in Fehlermeldungen oder Protokolleinträge auf.
10. Führe die Kommunikation zwischen Client und Server in der Produktionsumgebung über HTTPS durch.

## Quellcode

Wenn du die Server- und Client-Architektur von Tutisella! genauer untersuchen möchtest, kannst du die folgenden Quelldateien heranziehen.

| Quelle | Verantwortlichkeit |
|---|---|
| [initialize.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart) | Starten des Servers und Verwalten von HTTP-Anfragen |
| [compile.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile.dart) | Kompilieren von Dart-Code zu JavaScript |
| [compile_debug.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/compile_debug.dart) | Neukompilierung im Entwicklungsmodus |
| [dependency_check.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart) | AST-basierte Abhängigkeitsprüfung |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | HTML-Generierung und Übertragung von Seitendaten |
| [client.dart](https://github.com/Welverus/Tutisella/blob/main/lib/client.dart) | Initialisierung des Clients und Protokollsystem |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Client-Oberfläche und DOM-Verwaltung |
| [server.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart) | Lesen und Beantworten von HTTP-Anfragen |
| [client_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart) | Senden von Daten vom Browser an den Server |
| [tutisella.dart](https://github.com/Welverus/Tutisella/blob/main/lib/tutisella.dart) | Plattformspezifische bedingte Exporte |