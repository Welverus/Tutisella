# Sicherheit und Isolierung

Das größte Risiko beim Schreiben von sowohl Server- als auch Client-Code in Dart innerhalb desselben Projekts besteht darin, dass geheime Serverschlüssel, Datenbanktreiber oder Administratorlogik in die JavaScript-Datei des Clients gelangen.

Tutisella! überlässt dieses Leck nicht dem Zufall. Vor dem Start der Anwendung analysiert es den gesamten Abhängigkeitsbaum statisch und bricht die Kompilierung ab, sobald es eine gefährliche Überschneidung erkennt.

## 1. Wie funktioniert die Abhängigkeitsprüfung?

Wenn `Tutisella().init(...)` ausgeführt wird, erstellt der Compiler zwei getrennte Abhängigkeitsbäume:

1. **Server-Baum:** Beginnt bei der Haupteinstiegsdatei (`main`) und durchsucht alle Serverimporte außerhalb von `app.dart`.
2. **Client-Baum:** Durchsucht alle Dateien, die von der für den Browser zu kompilierenden Datei `app.dart` und allen ihren Importen aus erreichbar sind.

Wenn sich eine Datei zwischen diesen beiden Bäumen überschneidet oder auf Client-Seite eine verbotene Dart-Bibliothek verwendet wird, erscheint in der Konsole ein `[SECURITY]`-Fehler und der Server wird nicht gestartet.

### Wichtigste auf dem Client verbotene Bibliotheken

SDK-Bibliotheken, die in der Browser-Umgebung nicht ausgeführt werden können oder die Sicherheitsgrenze überschreiten würden, werden blockiert:

- `dart:io` (Dateisystem, Sockets, Umgebungsvariablen)
- `dart:isolate` und `dart:ffi`
- `shelf`, `shelf_static` und ausschließlich für den Server geschriebene Datenbanktreiber

```text
SERVER: bin/my_app.dart -> bin/server/db.dart
CLIENT: bin/app.dart -> bin/server/db.dart
[SECURITY] Kollidierende Datei: .../bin/server/db.dart
[SECURITY] Sicherheitsprüfung fehlgeschlagen. Kompilierung abgebrochen.
```

## 2. Kollidierende Dateien und `sharedFiles`

In manchen Fällen müssen sowohl der Server als auch der Client dieselbe reine Datendatei verwenden (z. B. eine Liste unterstützter Sprachcodes oder eine konstante `enum`-Datei).

Wenn eine solche Datei auf beiden Seiten importiert wird, lehnt die Sicherheitsprüfung dies standardmäßig ab. Um anzugeben, dass die Datei tatsächlich eine sichere gemeinsame Ressource ist, kannst du den Parameter `sharedFiles` verwenden.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'constants/langs.dart',
  ],
);
```

Der in `sharedFiles` angegebene Dateipfad wird relativ zur Einstiegsdatei aufgelöst.

> Füge der Liste `sharedFiles` ausschließlich reine Konstanten, Modelle oder Hilfsklassen hinzu. Nimm niemals eine Datei in diese Liste auf, die `dart:io` enthält oder geheime Informationen speichert.

Darüber hinaus wird im Schritt `verifyUnchanged` erneut überprüft, dass die während der Kompilierung analysierten Dateien auf der Festplatte nicht verändert wurden; ändert sich während der Kompilierung ein Dateipfad oder dessen Inhalt, wird der Vorgang abgebrochen.

## 3. Dateisystem- und Pfadsicherheit

### Schutz von `Assets.readFile`

`Assets.readFile` und `Assets.readJson` können ausschließlich Dateien innerhalb des Ordners `assets/` im Projektstammverzeichnis lesen.

- Pfade, die die Zeichen `..`, `.`, `\` oder `:` enthalten, werden sofort abgelehnt.
- Auf dem Server wird nach dem Auflösen symbolischer Verknüpfungen erneut überprüft, ob der tatsächliche Dateipfad weiterhin innerhalb des Verzeichnisses `assets/` liegt.

### Schutz von `FileUpload`

Bei der Entgegennahme von Dateien von Benutzern werden gefährliche ausführbare Dateien standardmäßig blockiert (Dateiendungen wie `apk`, `exe`, `sh`, `bat`, `dll`, `jar` und ähnliche).

Darüber hinaus darf der Upload-Ordner nicht mit öffentlichen oder sensiblen Verzeichnissen wie `assets/`, `bin/` oder `build/` kollidieren; bei einer Überschneidung startet der Server nicht.

## 4. Netzwerk-, Sitzungs- und Injektionsschutz

Tutisella! bringt standardmäßig Schutzmaßnahmen gegen gängige Webangriffe mit:

| Schicht | Angewandter Schutz |
|---|---|
| `Session` | `HttpOnly`, `SameSite=Lax`, in der Produktion `Secure` und das Präfix `__Host-tutisella-`. |
| `Client.send` und `Server.read` | `same-origin`-Pflicht, Überprüfung von `X-Tutisella-Request: 1`, Größen- und Zeitlimits. |
| HTML und `Import` | Spezielles HTML-Escaping (`HtmlEscape`) und CSS-textsichere Kodierung. |
| Protokoll-Ratenbegrenzung | Der Endpunkt `/_tutisella/log` begrenzt die Anzahl der Protokolle pro Sekunde und Browser. |

## 5. Häufige Fehler

**Ich erhalte den Fehler `[SECURITY] Verbotene Bibliothek auf dem Client: dart:io`.**
`app.dart` oder eine davon importierte Seiten-/Schemadatei verwendet direkt oder indirekt `dart:io`. Verfolge die in der Konsole ausgegebene Importkette und verschiebe den Servercode in den Ordner `server/`.

**Ich habe den Fehler `[SECURITY] Kollidierende Datei` erhalten, obwohl die Datei keinen Servercode enthält.**
Wenn es eine Konstantendatei gibt, die von beiden Seiten verwendet wird, füge sie der Liste `Tutisella().init(..., sharedFiles: ['dosya_yolu.dart'])` hinzu.

**Wird mein geheimer API-Schlüssel verborgen, wenn ich ihn in `app.dart` in `if (!Page.info.isBrowser)` schreibe?**
Nein. Der gesamte Code in `app.dart` wird in `main.js` kompiliert und kann von jedem gelesen werden, der den Browser öffnet. Bewahre geheime Schlüssel ausschließlich in `my_app.dart` und im Ordner `server/` auf.

**Ich habe `assets/uploads` als Upload-Ordner angegeben, aber der Server ist nicht gestartet.**
`assets/` ist ein direkt nach außen hin öffentlicher statischer Ordner. Um hochgeladene Benutzerdateien zu schützen, lege einen separaten Ordner wie `uploads` im Projektstammverzeichnis fest.

## Zusammenfassung

| Bedarf | Lösung |
|---|---|
| Server- und Client-Code trennen | Server-Code in `server/` und Benutzeroberfläche in `app/` halten |
| Sichere gemeinsame Konstante teilen | `Tutisella().init(..., sharedFiles: ['...'])` |
| Geheime Schlüssel schützen | Ausschließlich in `handle` oder Serverdiensten verwenden |
| Upload-Sicherheit gewährleisten | Mit `FileUpload` ein separates Upload-Verzeichnis und Dateiendungsregeln festlegen |
| JSON-Endpunkte schützen | `Client.send` und `Server.read` verwenden |
