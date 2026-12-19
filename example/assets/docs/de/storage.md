# Sitzung und Speicherung

Daten, die in Variablen gehalten werden, gehen verloren, wenn die Seite vollständig neu geladen wird. Um den Anmeldestatus von Nutzern zu erhalten, einen Warenkorb zu speichern oder die Theme-Auswahl zu merken, brauchst du eine dauerhafte Speicherung.

Tutisella! bietet dafür zwei separate Systeme.

| System | Wo läuft es? | Wofür wird es verwendet? |
|---|---|---|
| `Session` | Server | Anmeldedaten, Sitzungsschlüssel und benutzerspezifische sichere Daten. |
| `TutisellaDB` | Client (Browser) | Einstellungen, Cache, Entwürfe und Daten, die im Browser verbleiben sollen. |

## 1. Serverseitige Session

`Session` arbeitet über HTTP-Cookies (`Cookie`). Die Daten werden mit den Schutzmechanismen `HttpOnly` und `SameSite=Lax` gespeichert; JavaScript-Code im Browser kann also nicht auf diese Werte zugreifen.

### Grundlegende Operationen

```dart
Session.setSession('user', 'ali', duration: Duration(days: 7));
final user = Session.getSession('user');
Session.removeSession('user');
```

| Methode | Rückgabe | Beschreibung |
|---|---|---|
| `Session.isAvailable` | `bool` | Befinden wir uns gerade innerhalb einer gültigen Serveranfrage? |
| `Session.getSession(key)` | `String?` | Liest den Sitzungswert. Gibt `null` zurück, falls nicht vorhanden. |
| `Session.setSession(key, value, {duration})` | `bool` | Schreibt den Sitzungswert. Gibt bei Erfolg `true` zurück. |
| `Session.removeSession(key)` | `bool` | Löscht den Sitzungswert. Gibt bei Erfolg `true` zurück. |

Wenn `duration` nicht angegeben wird, bleibt die Sitzung gültig, bis der Nutzer den Browser schließt. Wird sie angegeben, muss sie mindestens 1 Sekunde betragen.

### Wichtige Sicherheitsregeln

`Session` wendet strenge Regeln an, um Fehlverwendung zu verhindern.

- **Schreiben und Löschen funktionieren nur bei `POST`-, `PUT`-, `PATCH`- und `DELETE`-Anfragen.** Wenn du `setSession` oder `removeSession` bei einer `GET`-Anfrage wie dem Öffnen einer Seite aufrufst, wird der Vorgang abgelehnt und gibt `false` zurück.
- **Lesen (`getSession`) funktioniert bei allen Anfragen.** Du kannst während einer Seitenanfrage `getSession` innerhalb von `handle` aufrufen und das Ergebnis über `Server.getPage(..., data: ...)` an die Seite übergeben.
- **Es findet eine Same-Origin-Prüfung statt.** Anfragen von einer anderen Website dürfen die Sitzung nicht verändern.
- **Regeln für Schlüssel:** Ein Schlüssel darf nur Buchstaben, Ziffern, `_` und `-` enthalten und muss zwischen 1 und 100 Zeichen lang sein.
- **Größenbegrenzung:** Das erzeugte Cookie darf maximal 4096 Bytes groß sein. Speichere große Daten in der Serverdatenbank statt im Cookie und lege im Cookie nur einen Sitzungsschlüssel ab.
- **Produktionsumgebung:** Bei `isDebugMode: false` werden Cookies mit `Secure` und dem Präfix `__Host-tutisella-` gesendet (gültig über HTTPS-Verbindungen). Im Entwicklungsmodus (`isDebugMode: true`) entfällt die `Secure`-Pflicht, damit es lokal unter `http://localhost` funktioniert.

### Beispiel: Anmeldeablauf

Beispiel für das Starten, Lesen und Beenden einer Sitzung in `handle` auf dem Server:

```dart
Tutisella().init(
  pages,
  handle: (request) async {
    final path = '/${request.url.path}';
    if (path == '/api/login') {
      final body = await Server.read(request);
      if (body == null) {
        return Server.reply({'ok': false}, statusCode: 400);
      }
      if (body['user'] == 'ali' && body['pass'] == '1234') {
        final saved = Session.setSession('user', 'ali', duration: Duration(days: 7));
        if (!saved) {
          return Server.reply({'ok': false}, statusCode: 403);
        }
        return Server.reply({'ok': true});
      }
      return Server.reply({'ok': false}, statusCode: 401);
    }
    if (path == '/api/logout') {
      if (request.method != 'POST') {
        return Server.reply({'ok': false}, statusCode: 405);
      }
      final removed = Session.removeSession('user');
      if (!removed) {
        return Server.reply({'ok': false}, statusCode: 403);
      }
      return Server.reply({'ok': true});
    }
    if (path == '/profile') {
      final user = Session.getSession('user');
      if (user == null) {
        return Server.getPage('/login');
      }
      return Server.getPage('/profile', data: {'user': user});
    }
    return null;
  },
);
```

Die Ergebnisse von `setSession` und `removeSession` werden geprüft. Abgelehnte Vorgänge liefern `403` mit `ok: false`; eine Erfolgsmeldung wird nur gesendet, wenn der Vorgang `true` zurückgibt.

Auf dem Client wird beim Klick auf die Anmelde-Schaltfläche über `Client.send` eine `POST`-Anfrage an den Server gesendet.

```dart
.button(
  text: 'Anmelden',
  onClick: (details) async {
    final result = await Client.send('/api/login', {
      'user': 'ali',
      'pass': '1234',
    });
    if (result != null && result['ok'] == true) {
      await Navigator.goPage('/profile');
    } else {
      showErrorToast('Anmeldung fehlgeschlagen.');
    }
  },
)
```

> Der Cache-Header von Antworten, die `Session` verwenden, wird automatisch auf `private, no-store` gesetzt. So wird verhindert, dass die private Seite eines Nutzers einem anderen aus dem Cache ausgeliefert wird.

> Führe Sicherheitsprüfungen immer auf dem Server durch. Halte den Cookie-Wert nur im Zusammenspiel mit deinem Authentifizierungsmechanismus aussagekräftig.

## 2. Browserseitige TutisellaDB

`TutisellaDB` ist ein dauerhaftes Speicherwerkzeug, das auf der integrierten `IndexedDB`-Datenbank des Browsers basiert. Selbst wenn die Seite neu geladen oder der Browser geschlossen und wieder geöffnet wird, bleiben die Daten auf dem Gerät des Nutzers erhalten.

### Initialisierung und Box-Konzept

Daten werden in zwei Ebenen organisiert: `box` (Box) und `tag` (Tag).

```dart
final db = TutisellaDB('my_app');
```

Wird kein Datenbankname angegeben, wird standardmäßig `'default'` verwendet. Da alle Operationen asynchron sind, wird mit `await` auf sie gewartet.

### Daten schreiben und lesen

```dart
await db.add(
  box: 'settings',
  tag: 'theme',
  value: 'dark',
);

final theme = await db.get(
  box: 'settings',
  tag: 'theme',
);
```

Als `value` kannst du alle Basistypen speichern, die sich in JSON umwandeln lassen (`String`, `int`, `double`, `bool`, `List`, `Map`). Wenn du `add` erneut mit demselben `box` und `tag` aufrufst, wird der alte Wert überschrieben.

### Alle Methoden

| Methode | Rückgabe | Beschreibung |
|---|---|---|
| `add(box:, tag:, value:)` | `Future<void>` | Fügt einen Eintrag hinzu oder aktualisiert ihn. |
| `get(box:, tag:)` | `Future<dynamic>` | Liest einen einzelnen Eintrag. Gibt `null` zurück, falls nicht vorhanden. |
| `getBox(box:)` | `Future<Map<String, dynamic>>` | Gibt alle Tags und Werte in der Box zurück. |
| `contains(box:, tag:)` | `Future<bool>` | Prüft, ob ein bestimmtes Tag in der Box vorhanden ist. |
| `existsBox(box:)` | `Future<bool>` | Prüft, ob mindestens ein Eintrag in der Box vorhanden ist. |
| `remove(box:, tag:)` | `Future<void>` | Löscht einen einzelnen Eintrag aus der Box. |
| `removeBox(box:)` | `Future<void>` | Löscht eine gesamte Box. |
| `clear()` | `Future<void>` | Löscht alle Daten in der Datenbank. |

### Beispiel: Theme-Einstellung merken

```dart
final db = TutisellaDB('app');
String activeMode = 'dark';

Page(
  path: '/',
  pageStarted: () async {
    final saved = await db.get(box: 'prefs', tag: 'mode');
    if (saved is String) {
      activeMode = saved;
      setState();
    }
  },
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .p('Aktiver Modus: $activeMode'),
        .button(
          text: 'Modus wechseln',
          onClick: (details) async {
            activeMode = activeMode == 'dark' ? 'light' : 'dark';
            await db.add(box: 'prefs', tag: 'mode', value: activeMode);
            setState();
          },
        ),
      ],
    ),
  ],
)
```

## 3. Trennung zwischen Server und Client

Die beiden Systeme arbeiten in entgegengesetzten Umgebungen.

| Aufruf | Auf dem Server | Auf dem Client |
|---|---|---|
| `Session` lesen | Liest aus dem Cookie. | Gibt `null` zurück. |
| `Session` schreiben oder löschen | Schreibt bei `POST/PUT/PATCH/DELETE`-Anfragen. | Schreibt eine Warnung ins Protokoll, gibt `false` zurück. |
| `TutisellaDB`-Methoden | Schreibt eine Warnung ins Protokoll, gibt einen leeren Wert zurück. | Läuft auf der `IndexedDB` des Browsers. |

Verwende `Session`-Aufrufe daher in `handle` (oder in serverspezifischem Code) und `TutisellaDB`-Aufrufe in Event-Funktionen oder innerhalb von `pageStarted`.

## 4. Häufige Fehler

**Ich habe `Session.setSession` in `handle` aufgerufen, aber es wurde nicht in den Browser geschrieben.**
Möglicherweise hast du versucht, während einer `GET`-Anfrage wie einer Seitennavigation zu schreiben. Schreiben und Löschen sind nur bei `POST`-, `PUT`-, `PATCH`- oder `DELETE`-Anfragen erlaubt. Sende vom Browser aus eine `POST`-Anfrage mit `Client.send(...)` und schreibe auf dem Server.

**Im Browser gibt `Session.getSession` immer `null` zurück.**
`Session`-Cookies sind als `HttpOnly` markiert und für Browsercode gesperrt. Lies den Wert auf dem Server und sende ihn über Seitendaten (`data`) oder `Server.reply` an den Client.

**Ich habe einen Wert mit `TutisellaDB` gespeichert, aber er wird beim Öffnen der Seite nicht angezeigt.**
Wenn `builder` zum ersten Mal auf dem Server läuft, kann er nicht auf die Browserdatenbank zugreifen. Lies den gespeicherten Wert innerhalb von `pageStarted` und aktualisiere anschließend die Oberfläche mit `setState()`.

**Ich habe eine eigene Dart-Klasse an `TutisellaDB` übergeben und eine Fehlermeldung erhalten.**
Werte werden als JSON gespeichert. Wandle deine eigene Klasse vor dem Speichern in das Format `Map<String, dynamic>` um.

**Ich habe `duration: Duration.zero` übergeben, aber die Sitzung wurde nicht gelöscht.**
Die Dauer in `setSession` muss mindestens 1 Sekunde betragen. Um die Sitzung zu löschen, verwende `Session.removeSession('schluessel')`.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| Sitzung auf dem Server lesen | `Session.getSession(key)` |
| Sitzung auf dem Server mit `POST`-Anfrage schreiben | `Session.setSession(key, value, duration: ...)` |
| Sitzung auf dem Server beenden | `Session.removeSession(key)` |
| Daten dauerhaft im Browser speichern | `add` und `get` in `TutisellaDB` |
| Alle Daten einer Box abrufen oder löschen | `getBox`, `removeBox`, `clear` |