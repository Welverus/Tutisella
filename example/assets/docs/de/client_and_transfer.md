# JSON-Anfragen und Fehlerbehandlung

Nicht für jede Interaktion muss die Seite neu geladen oder eine komplett neue `Page` zurückgegeben werden. Um ein Formular im Hintergrund abzusenden, ein Like hinzuzufügen, Suchergebnisse abzurufen oder sich anzumelden, kannst du JSON-Daten direkt vom Client an den Server senden und eine Antwort empfangen.

Tutisella! stellt dafür im Browser `Client.send` und auf dem Server `Server.read` und `Server.reply` bereit.

## 1. Anfragen vom Client senden (`Client.send`)

`Client.send` sendet aus dem Browser sicher eine JSON-`POST`-Anfrage an deinen eigenen Server und dekodiert das vom Server zurückgegebene JSON-Objekt.

```dart
.button(
  text: 'Speichern',
  onClick: (details) async {
    final res = await Client.send('/api/profile', {
      'name': 'Ada',
      'role': 'Entwicklerin',
    });
    if (res != null && res['ok'] == true) {
      showSuccessToast('Profil aktualisiert.');
    } else {
      showErrorToast('Vorgang konnte nicht abgeschlossen werden.');
    }
  },
)
```

### Parameter

| Parameter | Typ | Standard | Beschreibung |
|---|---|---|---|
| `path` | `String` | Erforderlich | Same-Origin-Serverpfad, der mit `/` beginnt. |
| `data` | `Map<String, dynamic>` | Erforderlich | Daten-Map, die als JSON gesendet wird. |
| `timeout` | `Duration` | `20 Sekunden` | Wird die Anfrage nicht innerhalb der angegebenen Zeit abgeschlossen, wird sie abgebrochen (`408`). |
| `maxBytes` | `int` | `1048576` (1 MB) | Maximale Bytegröße des gesendeten JSON-Bodys. |

> `Client.send` erlaubt keine Anfragen an externe Adressen (`https://...` oder `//...`) und fügt der gesendeten Anfrage automatisch den Header `X-Tutisella-Request: 1` hinzu.

## 2. Anfragen auf dem Server lesen und beantworten

Um innerhalb von `handle` auf dem Server den eingehenden JSON-Body zu lesen, wird `Server.read(request)` verwendet, und um eine JSON-Antwort zurückzugeben, `Server.reply(...)`.

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/profile') {
      final body = await Server.read(request);
      if (body == null) {
        return null;
      }
      final name = body['name']?.toString().trim() ?? '';
      if (name.isEmpty) {
        return Server.reply({'error': 'Name darf nicht leer sein.'}, statusCode: 400);
      }
      return Server.reply({'ok': true, 'savedName': name});
    }
    return null;
  },
);
```

### Was prüft `Server.read` automatisch?

Beim Aufruf von `Server.read` wird nicht nur der Body gelesen, sondern es werden auch grundlegende Sicherheits- und Formatprüfungen selbstständig durchgeführt:

- Erwartet als Anfragemethode `POST` (andernfalls `405`).
- Überprüft den Header `X-Tutisella-Request: 1` sowie die Herkunft (`same-origin`) (bei Nichtübereinstimmung `403`).
- Verlangt den Header `Content-Type` mit dem Wert `application/json` (andernfalls `415`).
- Verhindert, dass die Body-Größe das Limit `maxBytes` und die Lesezeit das Limit `timeout` überschreitet (`413` und `408`).
- Erzwingt, dass der JSON-Body ein `Map<String, dynamic>`-Objekt ist (andernfalls `400`).

Wenn eine dieser Regeln verletzt wird, gibt `Server.read` `null` zurück, und beim Verlassen von `handle` sendet Tutisella! automatisch eine JSON-Antwort `{"error": "..."}` mit dem entsprechenden HTTP-Statuscode.

### Parameter von `Server.read` und `Server.reply`

| Methode | Parameter | Standard | Beschreibung |
|---|---|---|---|
| `Server.read` | `maxBytes` | `1048576` (1 MB) | Maximal akzeptierter JSON-Body. |
| `Server.read` | `timeout` | `10 Sekunden` | Zeitlimit beim Lesen des Streams. |
| `Server.read` | `allowedOrigin` | `null` | Optional eine benutzerdefinierte Origin-Überprüfung. |
| `Server.reply` | `data` | Erforderlich | JSON-Map, die in den Antwort-Body geschrieben wird. |
| `Server.reply` | `statusCode` | `200` | HTTP-Statuscode. |

## 3. Fehler mit Rückgabewerten behandeln

Eine Service-Funktion kann bei einem Fehler `null` zurückgeben. Die aufrufende Funktion prüft das Ergebnis und gibt Fehlermeldung und HTTP-Status über `Server.reply` zurück; `return` beendet die Verarbeitung.

```dart
import 'package:tutisella/tutisella.dart';

Future<Map<String, dynamic>?> loadUser(String id) async {
  if (id.isEmpty) return null;
  return {'id': id, 'name': 'Ada'};
}

Future<Response?> handleUser(Request request) async {
  if (request.url.path != 'api/user') return null;
  final user = await loadUser(request.url.queryParameters['id'] ?? '');
  if (user == null) {
    return Server.reply({'error': 'Benutzer-ID erforderlich.'}, statusCode: 400);
  }
  return Server.reply(user);
}
```

Übergib `handleUser` an `init()` mit `handle: handleUser`. Ist `id` bei einer Anfrage an `/api/user` leer, wird eine Fehlermeldung mit Status `400` zurückgegeben. Bei anderen Pfaden setzt `null` das normale Routing fort. So werden Anwendungsfehler ausdrücklich behandelt, ohne Ausnahmen zu werfen.

## 4. Was passiert, wenn `Client.send` einen Fehler zurückgibt?

Wenn der Server einen anderen HTTP-Code als `2xx` zurückgibt oder die Netzwerkverbindung abbricht, wirft `Client.send` keine Ausnahme, sondern schreibt ein Fehlerprotokoll im Format `[STATUS] Nachricht` in die Client-Konsole und gibt `null` zurück. So kannst du mit der Prüfung `if (res == null)` dem Benutzer eine sichere Benachrichtigung anzeigen.

## 5. Server und Client

`Client.send` ist nur im Browser sinnvoll; wird es auf dem Server aufgerufen, gibt es eine Warnung aus und gibt `null` zurück. `Server.read` und `Server.reply` hingegen können nur serverseitig innerhalb von `handle` verwendet werden.

Wenn eine `X-Tutisella-Request: 1`-Anfrage von keinem `handle`-Zweig behandelt wird und `null` zurückgegeben wird, antwortet der Server automatisch mit dem Statuscode `404` und der JSON-Antwort `{"error": "Vorgang nicht gefunden."}`.

## Zusammenfassung

| Bedarf | Verwendung |
|---|---|
| JSON vom Browser an den Server senden | `await Client.send('/api/yol', {...})` |
| JSON-Body auf dem Server lesen | `await Server.read(request)` |
| JSON-Antwort vom Server zurückgeben | `Server.reply({...}, statusCode: 200)` |
| Aus einem Vorgang mit HTTP-Fehler aussteigen | `return Server.reply({'error': 'Benutzer-ID erforderlich.'}, statusCode: 400);` |
