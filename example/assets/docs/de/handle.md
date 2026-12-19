# Abfangen mit Handle

Wenn du eine Website besuchst, sendet dein Browser eine HTTP-Anfrage an den entsprechenden Server. Der Server wertet diese Anfrage aus und gibt eine HTTP-Antwort zurück.

Diese Antwort kann ein HTML-Dokument, JSON-Daten, ein Bild, eine Datei oder einfach nur Text sein.

Wenn du in Tutisella! eine `Page` definierst, werden Aufgaben wie das Auswerten eingehender Anfragen und das Erstellen des zugehörigen HTML-Dokuments automatisch ausgeführt.

In manchen Fällen möchtest du jedoch vor dem Erstellen der Seite Informationen aus einer Datenbank abrufen, die Berechtigungen des Benutzers prüfen oder direkt eine API-Antwort zurückgeben.

Diese Vorgänge kannst du mit der Funktion `handle` umsetzen.

## 1. Was ist Handle?

`handle` ist eine Funktion, mit der du eingehende HTTP-Anfragen an den Tutisella!-Server auf Anwendungsebene verarbeiten kannst.

Sie wird beim Starten deiner Anwendung als Parameter an die Methode `Tutisella().init()` übergeben.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      print(request.url.path);

      return null;
    },
  );
}
```

In diesem Beispiel geben wir die Adresse jeder Anfrage, die die Funktion `handle` erreicht, in der Serverkonsole aus.

Wenn du in deinem Browser die Adresse `http://localhost:8884/about` besuchst, kannst du in der Konsole eine Ausgabe wie die folgende sehen.

```text
about
main.js
```

Denke daran, dass der Browser beim Besuch einer Webseite mehrere HTTP-Anfragen senden kann. JavaScript-Dateien, Bilder und andere Ressourcen können über separate HTTP-Anfragen abgerufen werden.

### Definition der Handle-Funktion

Im Quellcode von Tutisella! ist `handle` wie folgt definiert.

```dart
FutureOr<Response?> Function(Request request)? handle
```

Aus dieser Definition lassen sich vier wichtige Schlüsse ziehen.

- Die Verwendung von `handle` ist optional.
- Als Parameter wird ein `Request`-Objekt übergeben.
- Sie kann synchron oder asynchron ausgeführt werden.
- Sie kann ein `Response`-Objekt oder `null` zurückgeben.

[Quellcode ansehen | Tutisella! Serverkonfiguration](https://github.com/Welverus/Tutisella/blob/main/lib/src/services/initialize.dart)

## 2. Request und Response

Tutisella! nutzt für die Verwaltung von HTTP-Anfragen und -Antworten das Paket [Shelf](https://pub.dev/packages/shelf) aus dem Dart-Ökosystem.

Daher kannst du die Klassen `Request` und `Response` direkt über Tutisella! verwenden.

### Request

`Request` repräsentiert die vom Client an den Server gesendete HTTP-Anfrage.

Nehmen wir an, die folgende Adresse wird besucht.

```text
http://localhost:8884/books/42?lang=tr&view=detail
```

Auf verschiedene Informationen dieser Anfrage können wir wie folgt zugreifen.

```dart
handle: (request) async {
  print(request.method);
  print(request.url.path);
  print(request.url.pathSegments);
  print(request.url.queryParameters);
  print(request.requestedUri);
  print(request.headers);

  return null;
},
```

| Eigenschaft | Beispielwert |
|---|---|
| `request.method` | `GET` |
| `request.url.path` | `books/42` |
| `request.url.pathSegments` | `[books, 42]` |
| `request.url.queryParameters` | `{lang: tr, view: detail}` |
| `request.requestedUri` | `http://localhost:8884/books/42?lang=tr&view=detail` |
| `request.headers` | HTTP-Anfrage-Header |

Hier gibt es ein Detail, auf das du besonders achten musst.

Der Wert `request.url.path` beginnt nicht mit dem Zeichen `/`. Der in der Klasse `Page` verwendete Wert `path` beginnt hingegen mit dem Zeichen `/`.

```dart
// Request
request.url.path == 'books/42'

// Page
Page(path: '/books/42')
```

Bei einer Anfrage an die Startseite ist `request.url.path` ein leerer `String`.

[Dart Shelf | Request-Dokumentation](https://pub.dev/documentation/shelf/latest/shelf/Request-class.html)

### Response

`Response` repräsentiert die HTTP-Antwort, die der Server an den Client sendet.

Erstellen wir ein einfaches Beispiel.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Hallo Welt!');
  }

  return null;
},
```

Wenn du nun die Adresse `http://localhost:8884/hello` besuchst, erhältst du folgenden Text.

```text
Hallo Welt!
```

Für diesen Vorgang mussten wir keine `Page` definieren.

Die Klasse `Response` bietet verschiedene Konstruktormethoden für unterschiedliche HTTP-Statuscodes.

| Verwendung | HTTP-Code | Beschreibung |
|---|---|---|
| `Response.ok()` | `200` | Die Anfrage wurde erfolgreich verarbeitet. |
| `Response.movedPermanently()` | `301` | Die Ressource wurde dauerhaft verschoben. |
| `Response.found()` | `302` | Der Client wird an eine andere Adresse weitergeleitet. |
| `Response.badRequest()` | `400` | Ungültige Anfrage. |
| `Response.forbidden()` | `403` | Keine Zugriffsberechtigung vorhanden. |
| `Response.notFound()` | `404` | Ressource nicht gefunden. |
| `Response.internalServerError()` | `500` | Auf dem Server ist ein Fehler aufgetreten. |

Du kannst auch eine benutzerdefinierte HTTP-Antwort erstellen.

```dart
return Response(
  201,
  body: 'Eintrag erfolgreich erstellt.',
  headers: {
    'Content-Type': 'text/plain; charset=utf-8',
  },
);
```

[Dart Shelf | Response-Dokumentation](https://pub.dev/documentation/shelf/latest/shelf/Response-class.html)

## 3. Was bedeutet return null?

Um die Funktionsweise von `handle` zu verstehen, müssen wir die Aufgabe des Ausdrucks `return null` begreifen.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Hallo!');
  }

  return null;
},
```

In diesem Beispiel beantworten wir die Anfrage an `/hello` selbst. Die Verarbeitung der übrigen Anfragen überlassen wir Tutisella!.

| Rückgabewert | Verhalten |
|---|---|
| `Response` | Die vorbereitete HTTP-Antwort wird an den Client gesendet. |
| `Server.getPage()` | Die entsprechende Seite wird erstellt und als HTTP-Antwort zurückgegeben. |
| `Server.reply()` | Es wird eine HTTP-Antwort im JSON-Format zurückgegeben. |
| `null` | Für normale HTTP-Anfragen wird der Standardablauf von Tutisella! fortgesetzt. |

Beispielsweise kann die folgende Verwendung die Ausführung der Anwendung blockieren.

```dart
handle: (request) async {
  if (request.url.path == 'hello') {
    return Response.ok('Hallo!');
  }

  return Response.notFound('Nicht gefunden.');
},
```

Denn damit haben wir für alle Adressen außer `/hello` eine `404`-Antwort gesendet. Dazu gehören auch unsere registrierten Seiten, die Datei `/main.js` sowie unsere über `/assets/` bereitgestellten Ressourcen.

Für Anfragen, die du nicht gesondert verarbeitest, solltest du in der Regel `return null` verwenden.

> Bei speziellen Tutisella!-Anfragen, die über `Client.send()` gesendet werden und für die es keine Entsprechung gibt, erstellt der Server automatisch eine JSON-Fehlerantwort mit dem Statuscode `404`.

## 4. HTTP-Methoden prüfen

Bei der Auswertung einer HTTP-Anfrage können wir neben der Adresse auch prüfen, mit welcher Methode die Anfrage gesendet wurde.

| HTTP-Methode | Allgemeiner Verwendungszweck |
|---|---|
| `GET` | Eine Ressource lesen |
| `POST` | Daten senden oder eine neue Ressource erstellen |
| `PUT` | Eine Ressource vollständig aktualisieren |
| `PATCH` | Eine Ressource teilweise aktualisieren |
| `DELETE` | Eine Ressource löschen |
| `HEAD` | Die Antwort-Header einer Ressource abrufen |

Über dieselbe Adresse lassen sich verschiedene Aktionen ausführen.

```dart
handle: (request) async {
  if (request.url.path == 'api/books') {
    switch (request.method) {
      case 'GET':
        return Response.ok('Bücher wurden aufgelistet.');

      case 'POST':
        return Response.ok('Anfrage zum Hinzufügen des Buches erhalten.');

      default:
        return Response(
          405,
          headers: {'Allow': 'GET, POST'},
        );
    }
  }

  return null;
},
```

In diesem Beispiel akzeptiert die Adresse `/api/books` ausschließlich die Methoden `GET` und `POST`.

Wird eine nicht unterstützte Methode verwendet, wird eine `405 Method Not Allowed`-Antwort gesendet.

## 5. Eine Seite mit Server.getPage zurückgeben

Nehmen wir an, wir möchten eine Buchdetailseite erstellen.

Wenn der Benutzer die Adresse `/books/42` besucht, soll der Server das entsprechende Buch finden und unter Verwendung der Buchdaten eine Seite erstellen.

Definieren wir zunächst unsere Seite in `app.dart`.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/books/:id',
    builder: (data) {
      return [
        .h1(data['title'] as String),
        .p(data['author'] as String),
        .p('Buchnummer: ${data['routeParams']['id']}'),
      ];
    },
  ),
];
```

Erstellen wir nun eine Beispieldatenquelle in der Datei, in der wir unsere Anwendung starten.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

const books = {
  '42': {
    'title': 'Çalıkuşu',
    'author': 'Reşat Nuri Güntekin',
  },
  '43': {
    'title': 'Kürk Mantolu Madonna',
    'author': 'Sabahattin Ali',
  },
};

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: (request) async {
      final parts = request.url.pathSegments;

      if (parts.length == 2 && parts.first == 'books') {
        if (request.method != 'GET' &&
            request.method != 'HEAD') {
          return Response(
            405,
            headers: {'Allow': 'GET, HEAD'},
          );
        }

        final id = parts[1];
        final book = books[id];

        if (book == null) {
          return Response.notFound('Buch nicht gefunden.');
        }

        return Server.getPage(
          '/${request.url.path}',
          data: book,
        );
      }

      return null;
    },
  );
}
```

Wenn wir nun die Adresse `/books/42` besuchen, wird folgender Inhalt erzeugt.

```text
Çalıkuşu
Reşat Nuri Güntekin
Buchnummer: 42
```

### Was ist im Hintergrund passiert?

1. Der Browser hat eine HTTP-Anfrage an `/books/42` gesendet.
2. Die Funktion `handle` hat die Adresse der Anfrage ausgewertet.
3. Über `pathSegments` wurde der Wert `42` ermittelt.
4. In der Datenquelle wurde das entsprechende Buch gefunden.
5. Die Buchinformationen wurden an die Methode `Server.getPage()` übergeben.
6. Tutisella! hat die Seite `/books/:id` gefunden.
7. Die `builder`-Funktion der Seite wurde ausgeführt.
8. Das erstellte HTML-Dokument wurde an den Browser gesendet.

Durch diesen Ablauf hat das von der `builder`-Funktion empfangene `data`-Objekt folgende Struktur.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin",
  "routeParams": {
    "id": "42"
  }
}
```

Die Werte `title` und `author` haben wir übergeben. Das Feld `routeParams` hingegen wurde von Tutisella! automatisch aus der dynamischen Seitenadresse erzeugt.

In einer echten Anwendung kannst du anstelle der Variable `books` aus unserem Beispiel eine Datenbank, ein Dateisystem oder einen externen Dienst verwenden.

[Quellcode ansehen | Server.getPage](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Quellcode ansehen | Seitenerstellung](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart)

## 6. Seite zurückgeben und Weiterleitungen durchführen

Bei der Verwendung von `Server.getPage()` gibt es eine wichtige Regel, die du beachten musst.

Tutisella! erzwingt, dass die Adresse der eingehenden Anfrage mit der Adresse der zu erstellenden Seite übereinstimmt.

Für eine Anfrage an `/books/42` ist beispielsweise die folgende Verwendung korrekt.

```dart
return Server.getPage(
  '/books/42',
  data: book,
);
```

Die folgenden Verwendungen führen jedoch zu einer Adressabweichung.

```dart
return Server.getPage('/books/:id');
```

```dart
return Server.getPage('/404');
```

In diesem Fall gibt Tutisella! eine Antwort mit dem Statuscode `400` zurück.

Bei dynamischen Adressen kannst du den aktuellen Anfragepfad verwenden.

```dart
return Server.getPage(
  '/${request.url.path}',
  data: book,
);
```

Wenn du den Benutzer wirklich auf eine andere Adresse umleiten möchtest, kannst du HTTP-Weiterleitungen nutzen.

```dart
handle: (request) async {
  if (request.url.path == 'old-profile') {
    return Response.found('/profile');
  }

  return null;
},
```

Nachdem der Browser die `302`-Antwort erhalten hat, sendet er eine neue Anfrage an `/profile`.

[Quellcode ansehen | Validierung der Seitenadresse](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/services/initialize.dart#L164-L183)

## 7. Query-Parameter lesen

Query-Parameter sind zusätzliche Informationen, die innerhalb einer URL nach dem Zeichen `?` gesendet werden.

```text
/search?q=dart&page=2&limit=10
```

Auf diese Parameter kannst du über `request.url.queryParameters` zugreifen.

```dart
handle: (request) async {
  if (request.url.path == 'search') {
    final params = request.url.queryParameters;

    final query = params['q'] ?? '';
    final page = int.tryParse(params['page'] ?? '') ?? 1;
    final limit = int.tryParse(params['limit'] ?? '') ?? 10;

    return Server.getPage(
      '/search',
      data: {
        'query': query,
        'page': page,
        'limit': limit,
      },
    );
  }

  return null;
},
```

Anschließend können wir diese Daten auf der entsprechenden Seite verwenden.

```dart
Page(
  path: '/search',
  builder: (data) => [
    .h1('Suchergebnisse'),
    .p('Suchbegriff: ${data['query']}'),
    .p('Seite: ${data['page']}'),
    .p('Ergebnislimit: ${data['limit']}'),
  ],
)
```

Query-Parameter werden als `String` abgerufen. Bei der Arbeit mit numerischen Werten solltest du eine Typumwandlung vornehmen und zulässige Wertebereiche zusätzlich validieren.

## 8. Mit Server.reply eine JSON-Antwort erstellen

Innerhalb von Tutisella! kannst du deine eigenen API-Dienste erstellen.

Die Methode `Server.reply()` wandelt das ihr übergebene `Map<String, dynamic>`-Objekt in das JSON-Format um und sendet es zusammen mit passenden HTTP-Headern an den Client.

```dart
handle: (request) async {
  if (request.url.path == 'api/status' &&
      request.method == 'GET') {
    return Server.reply({
      'success': true,
      'message': 'Der Server läuft.',
      'version': '1.0.0',
    });
  }

  return null;
},
```

Wenn wir `/api/status` besuchen, erhalten wir die folgende JSON-Antwort.

```json
{
  "success": true,
  "message": "Der Server läuft.",
  "version": "1.0.0"
}
```

Du kannst den HTTP-Statuscode auch selbst festlegen.

```dart
return Server.reply(
  {
    'success': false,
    'error': 'Buch nicht gefunden.',
  },
  statusCode: 404,
);
```

`Server.reply()` verwendet standardmäßig den Statuscode `200` und erzeugt die folgenden HTTP-Header.

```http
Content-Type: application/json; charset=utf-8
Cache-Control: no-store
X-Content-Type-Options: nosniff
```

## 9. Mit Server.read Daten vom Client empfangen

Tutisella! stellt drei aufeinander abgestimmte Methoden bereit, um einen JSON-basierten Datenaustausch zwischen Client und Server durchzuführen.

| Methode | Laufzeitumgebung | Aufgabe |
|---|---|---|
| `Client.send()` | Client | Sendet Daten an den Server. |
| `Server.read()` | Server | Validiert die eingehende Anfrage und liest die JSON-Daten. |
| `Server.reply()` | Server | Sendet eine JSON-Antwort an den Client. |

Bereiten wir unter Verwendung der im vorherigen Buchbeispiel erstellten Datenquelle `books` einen Dienst zum Abfragen von Büchern vor.

### Serverseite

```dart
handle: (request) async {
  if (request.url.path == 'api/books/find') {
    final body = await Server.read(request);

    if (body == null) return null;

    final id = body['id'];

    if (id is! String || id.isEmpty) {
      return Server.reply(
        {'error': 'Ungültige Buchnummer.'},
        statusCode: 400,
      );
    }

    final book = books[id];

    if (book == null) {
      return Server.reply(
        {'error': 'Buch nicht gefunden.'},
        statusCode: 404,
      );
    }

    return Server.reply(book);
  }

  return null;
},
```

### Clientseite

```dart
Block.button(
  text: 'Buch abrufen',
  onClick: (details) async {
    final result = await Client.send(
      '/api/books/find',
      {'id': '42'},
    );

    if (result == null) return;

    print(result['title']);
    print(result['author']);
  },
)
```

Beim Klick auf die Schaltfläche sendet der Client eine `POST`-Anfrage an den Server. Der Server validiert die Anfrage, findet das entsprechende Buch und gibt das Ergebnis im JSON-Format zurück.

```json
{
  "title": "Çalıkuşu",
  "author": "Reşat Nuri Güntekin"
}
```

Während dieses Vorgangs muss die Seite nicht neu geladen werden.

Wenn die Anfrage fehlschlägt oder der Server einen nicht erfolgreichen HTTP-Statuscode zurückgibt, protokolliert `Client.send()` den Fehler und gibt `null` zurück.

### Welche Prüfungen führt Server.read durch?

`Server.read()` führt verschiedene Validierungen durch, bevor die eingehenden Daten gelesen werden.

| Prüfung | Standardverhalten |
|---|---|
| HTTP-Methode | Nur `POST` wird akzeptiert. |
| Inhaltstyp | Muss `application/json` sein. |
| Tutisella! Anfrage-Header | Es wird nach `X-Tutisella-Request: 1` gesucht. |
| Anfragequelle | Herkunfts- und Same-Origin-Prüfungen werden durchgeführt. |
| Maximale Datengröße | 1 MiB |
| Zeitüberschreitung | 10 Sekunden |
| Datenstruktur | Muss ein JSON-Objekt sein. |

Einige Parameter kannst du nach deinen Bedürfnissen anpassen.

```dart
final body = await Server.read(
  request,
  maxBytes: 524288,
  timeout: const Duration(seconds: 5),
);
```

Wenn die Validierung fehlschlägt, ist der Rückgabewert von `Server.read()` gleich `null`. Tutisella! erstellt automatisch die entsprechende HTTP-Fehlerantwort.

Daher solltest du nach dem Lesevorgang folgende Prüfung durchführen.

```dart
if (body == null) return null;
```

Diese Prüfungen ersetzen keine Benutzerauthentifizierung oder Autorisierung.

[Quellcode ansehen | Server.read und Server.reply](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/server.dart)

[Quellcode ansehen | Client.send](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/network/client_web.dart)

## 10. Wie arbeitet Handle im Hintergrund?

Die allgemeine Reihenfolge der Anfrageverarbeitung des Tutisella!-Servers lässt sich vereinfacht wie folgt darstellen.

```text
HTTP-Anfrage
    │
    ├── Integritätsprüfung
    │
    ├── Anfragewarteschlange
    │
    ├── Sitzungsverwaltung
    │
    ├── Interne Tutisella!-Dienste
    │
    ├── Server.dispatch()
    │       │
    │       └── handle(request)
    │               │
    │               ├── Response → Antwort senden
    │               │
    │               └── null → Standardverarbeitung
    │
    ├── Konfigurationsdateien für die Bereitstellung
    │
    ├── /assets/
    │
    ├── /main.js
    │
    └── Seitenzuordnung und HTML-Generierung
```

Interne Dienste von Tutisella! wie Datei-Upload, Client-Protokolle und die Versionsprüfung für die Entwicklung können noch vor der Funktion `handle` ausgewertet werden.

Die Verarbeitung von Anfragen auf Anwendungsebene wird von der Methode `Server.dispatch()` gesteuert.

Diese Methode nutzt den [Zone](https://api.dart.dev/dart-async/Zone-class.html)-Mechanismus von Dart, um für jede Anfrage einen eigenen Ausführungskontext zu erstellen.

Dadurch können statische Methoden wie `Server.getPage()` und `Server.read()` auf Informationen der aktuell verarbeiteten Anfrage zugreifen.

Wenn innerhalb von `handle` ein unbehandelter Fehler auftritt, protokolliert `Server.dispatch()` zudem den Fehler und versucht, eine geeignete HTTP-Fehlerantwort zu erzeugen.

[Quellcode ansehen | Server.dispatch-Algorithmus](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/network/server.dart#L124-L156)

## 11. Servercode strukturieren

Mit dem Wachstum deiner Anwendung kann es die Lesbarkeit erschweren, wenn du alle Vorgänge direkt innerhalb von `init()` definierst.

Du kannst die Funktion `handle` in eine eigene Datei auslagern.

```text
bin/
├── my_app.dart
├── app.dart
├── server/
│   ├── handle.dart
│   ├── books.dart
│   └── authentication.dart
└── app/
    └── pages/
        ├── home.dart
        └── books.dart
```

### server/handle.dart

```dart
import 'package:tutisella/tutisella.dart';

Future<Response?> handleRequest(Request request) async {
  final path = request.url.path;

  if (path == 'api/status') {
    return Server.reply({
      'online': true,
    });
  }

  return null;
}
```

### my_app.dart

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';
import 'server/handle.dart';

void main() {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
    handle: handleRequest,
  );
}
```

So kannst du die Serverlogik und die Benutzeroberfläche in unterschiedlichen Dateien verwalten.

## 12. Sicherheitsaspekte

Die Funktion `handle` läuft serverseitig. Daher können Datenbankverbindungen, private API-Schlüssel sowie Authentifizierungs- und Autorisierungsvorgänge hier oder in Dateien ausgeführt werden, die ausschließlich auf dem Server verwendet werden.

Du darfst jedoch nicht vergessen, dass alle an den Client gesendeten Daten vom Benutzer eingesehen werden können.

Beispielsweise ist die folgende Verwendung unsicher.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
    'password': 'geheimes-passwort',
    'apiKey': 'geheimer-api-schluessel',
  },
);
```

Tutisella! wandelt die an die Seite übergebenen Daten in das JSON-Format um, kodiert sie mit Base64 und fügt sie in das erzeugte HTML-Dokument ein.

Base64 ist kein Verschlüsselungsverfahren. Selbst Daten, die du nicht in der Benutzeroberfläche anzeigst, können vom Benutzer ausgelesen werden.

Du solltest ausschließlich die Informationen senden, die der Client wirklich benötigt.

```dart
return Server.getPage(
  '/profile',
  data: {
    'username': 'JeaFriday',
  },
);
```

Darüber hinaus solltest du folgende Regeln beachten.

- Validiere alle vom Client eingehenden Daten serverseitig.
- Prüfe die Berechtigung des Benutzers für die jeweilige Aktion.
- Sende keine sensiblen Informationen über `Server.reply()` oder `Server.getPage()`.
- Importiere keine serverspezifischen Dateien innerhalb von `app.dart`.
- Zeige dem Benutzer niemals direkt Datenbankfehler oder interne Fehlerdetails an.

Tutisella! verfügt zudem über einen Mechanismus, der während des Kompilierens die Abhängigkeiten zwischen Server und Client prüft.

[Quellcode ansehen | Abhängigkeitsprüfung](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/dependency_check.dart)

## Zusammenfassung

Mit `handle` kannst du die HTTP-Anfragen deiner Tutisella!-Anwendung programmatisch verwalten.

| Anforderung | Mögliche Methode |
|---|---|
| Anfrageadresse ermitteln | `request.url.path` |
| Adresssegmente abrufen | `request.url.pathSegments` |
| Query-Parameter lesen | `request.url.queryParameters` |
| HTTP-Methode ermitteln | `request.method` |
| Textantwort zurückgeben | `Response.ok()` |
| Seite erstellen | `Server.getPage()` |
| JSON-Daten lesen | `Server.read()` |
| JSON-Antwort zurückgeben | `Server.reply()` |
| Auf eine andere Adresse umleiten | `Response.found()` |
| Standardablauf fortsetzen | `return null` |

Mit dieser Struktur kannst du innerhalb derselben Tutisella!-Anwendung dynamische Webseiten erstellen, Datenbankoperationen durchführen und deine eigenen HTTP-API-Dienste entwickeln.
