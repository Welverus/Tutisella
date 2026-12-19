# Fehlersuche

Zu sehen, was der im Browser laufende Code ausgibt, bei einem Fehler sofort benachrichtigt zu werden und die Seite bei Codeänderungen nicht manuell neu laden zu müssen, wirkt sich direkt auf die Entwicklungsgeschwindigkeit aus.

Tutisella! leitet Fehler und `print()`-Ausgaben aus dem Browser direkt an das Server-Terminal weiter und überwacht im Entwicklungsmodus Dateien, um die Seite automatisch neu zu laden.

| Werkzeug | Aufgabe |
|---|---|
| `isDebugMode: true` | Überwacht Dateien, kompiliert automatisch neu und lädt den Browser neu. |
| `onClientLOG` | Fängt `print()`-Logs aus dem Browser auf dem Server ab. |
| `onClientError` | Fängt unbehandelte Fehler aus dem Browser auf dem Server ab. |
| `systemLanguage` | Legt die Sprache der Framework-Logs (`trTR` oder `enEN`) fest. |

## 1. Entwicklungsmodus (isDebugMode)

Bei der lokalen Entwicklung kannst du `isDebugMode: true` an `Tutisella().init()` übergeben.

```dart
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    systemLanguage: .trTR,
  );
}
```

Wenn `isDebugMode: true` aktiviert ist, werden folgende Funktionen aktiv:

- **Dateiüberwachung:** Tutisella! prüft alle 500 Millisekunden die `.dart`-Dateien im Projekt. Sobald eine Änderung erkannt wird, wird der Client-Code neu kompiliert.
- **Live-Reload:** Bei erfolgreicher Kompilierung wird die Versionsnummer erhöht. Geöffnete Browser-Tabs erkennen dies über `/_tutisella/version` und laden die Seite automatisch neu.
- **Fehlerschutz:** Wenn ein normaler Kompilierungsfehler auftritt, wird im Terminal ein roter Fehler angezeigt, aber die zuvor funktionierende `main.js` bleibt erhalten. Schlägt die Abhängigkeitsprüfung fehl, wird die Auslieferung von JavaScript aus Sicherheitsgründen gestoppt (`503`).
- **Suchmaschinenschutz:** Seiten erhalten `noindex` und `robots.txt` blockiert das gesamte Crawling.

> Vergiss nicht, bei der Veröffentlichung `isDebugMode: false` zu setzen. Wenn die Umgebungsvariable `TUTISELLA_CONTAINER=1` gesetzt ist, wird `isDebugMode` außerdem automatisch auf `false` gestellt.

## 2. Client-Logs und print()

Jeder `print(...)`-Aufruf und jede interne Framework-Warnung, die du auf Client-Seite (Ereignisfunktionen, `pageStarted` usw.) schreibst, wird vom Browser automatisch per `navigator.sendBeacon('/_tutisella/log', ...)` an den Server gesendet.

```dart
.button(
  text: 'Testen',
  onClick: (details) {
    print('Button wurde geklickt.');
  },
)
```

Wenn diese Zeile ausgeführt wird, erscheint sie sowohl in der Entwicklerkonsole des Browsers als auch im Server-Terminal mit dem Tag `[CLIENT]`.

### Log-Präfixe

Logs vom Client werden je nach Präfix in unterschiedlichen Farben im Terminal dargestellt:

| Präfix | Darstellung im Server-Terminal |
|---|---|
| `[ERROR] ` | Roter Fehler (`[CLIENT]`) |
| `[WARNING] ` | Gelbe Warnung (`[CLIENT]`) |
| `[INFO] ` | Blaue/türkise Information (`[CLIENT]`) |
| `[SUCCESS] ` | Grüner Erfolg (`[CLIENT]`) |
| Einfacher Text ohne Präfix | Blaues Client-Log (`[CLIENT]`) |

### Log-Grenzwerte

Der Server wendet drei Grenzwerte an, um den Log-Endpunkt vor Überlastung zu schützen:

- Ein einzelnes Log darf maximal `8192` Bytes groß sein. Bei Überschreitung wird `413` zurückgegeben.
- Es werden maximal `100` Logs pro Sekunde akzeptiert. Bei Überschreitung wird `429` zurückgegeben.
- Es werden nur `POST`-Anfragen vom selben Ursprung (`same-origin`) akzeptiert.

### Verhalten auf statischen Seiten

Wenn eine Seite mit `exportStatic: true` statisch erzeugt wurde, läuft dahinter kein Tutisella!-Server. Daher sendet der Browser keine `sendBeacon`-Anfrage; lediglich Fehler, die mit `[ERROR] ` beginnen, werden in die eigene Fehlerkonsole des Browsers (`console.error`) geschrieben.

## 3. onClientLOG und onClientError

Vielleicht möchtest du Logs und Fehler vom Browser nicht nur im Terminal ausgeben, sondern in eine Datei speichern, Benachrichtigungen senden oder in eine Datenbank schreiben. Verwende dafür die Callbacks `onClientLOG` und `onClientError`.

```dart
import 'dart:io';
import 'package:tutisella/tutisella.dart';
import 'app.dart';

void main(List<String> arguments) {
  Tutisella().init(
    pages,
    isDebugMode: true,
    onClientLOG: (log) {
      File('client.log').writeAsStringSync(
        '${DateTime.now()} $log\n',
        mode: FileMode.append,
      );
    },
    onClientError: (error) {
      File('client_errors.log').writeAsStringSync(
        '${DateTime.now()} FEHLER: $error\n',
        mode: FileMode.append,
      );
    },
  );
}
```

### Unbehandelte Fehler

Die Client-Seite läuft innerhalb von `runZonedGuarded`. Wenn also bei einem Button-Klick oder einem asynchronen Vorgang ein unbehandelter Fehler ausgelöst wird, verstummt die Anwendung nicht einfach; der Fehler wird mit dem Präfix `[ERROR] ...` an den Server gemeldet und `onClientError` wird ausgelöst.

Im Text, der an `onClientError` übergeben wird, wird das führende `[ERROR] ` automatisch entfernt.

## 4. Ausgabesprache des Frameworks (PrintLang)

Die Terminal-Ausgaben und Fehlermeldungen von Tutisella! können auf Türkisch oder Englisch erfolgen. Die Standardsprache ist `PrintLang.enEN`. Für türkische Ausgaben übergib `systemLanguage: .trTR`.

```dart
Tutisella().init(
  pages,
  systemLanguage: .trTR,
);
```

## 5. Schrittweise Fehlersuche

1. **Die Browser-Seite ist leer oder zeigt alten Stand:** Prüfe im Server-Terminal, ob ein roter Kompilierungsfehler vorliegt. Wenn die Kompilierung fehlschlägt, erzeugt `DebugCompiler` keine neue Ausgabe.
2. **Seitenänderungen werden nicht übernommen:** Prüfe, ob `isDebugMode: true` aktiviert ist. Stelle außerdem sicher, dass die bearbeitete Datei tatsächlich von `app.dart` verwendet wird.
3. **Versionskonflikt-Fehler:** Wenn in der Browser-Konsole `Seiten- und JavaScript-Versionen stimmen nicht überein` erscheint, führe ein hartes Neuladen der Seite durch (`Ctrl + Shift + R`). Das HTML und die zwischengespeicherte `main.js` könnten zu unterschiedlichen Kompilierungen gehören.
4. **Beim Klicken auf den Button passiert nichts:** Schau nach, ob im Terminal eine rote `[CLIENT]`-Fehlerzeile erscheint, und überprüfe den Tab Netzwerk (`Network`) in den Entwicklertools des Browsers.

## 6. Häufige Fehler

**`onClientLOG` wurde ausgeführt, aber `onClientError` wurde nicht ausgelöst.**
`print('Fehler: ...')` zu schreiben zählt nicht als Fehler, sondern landet in `onClientLOG`. `onClientError` wird nur ausgelöst, wenn ein echter geworfener Fehler (oder ein Log mit dem Präfix `[ERROR] `) eingeht.

**Ich sehe `print`-Ausgaben im Terminal, aber nicht im Browser.**
`print` läuft an zwei verschiedenen Stellen: Wenn `builder` zum ersten Mal auf dem Server läuft, erscheint es nur im Server-Terminal. Ein `print`, das innerhalb von Ereignisfunktionen läuft, erscheint sowohl in der Browser-Konsole als auch im Server-Terminal.

**Ich habe eine Änderung vorgenommen, aber `DebugCompiler` hat sie nicht erkannt.**
`DebugCompiler` überwacht nur Dateien mit der Endung `.dart` (ausgenommen Ordner wie `build`, `assets` und solche, die mit `.` beginnen). Wenn sich HTML-, JSON- oder Asset-Dateien (`assets`) ändern, kann ein Neustart des Servers erforderlich sein.

**Ich habe in `onClientLOG` und `onClientError` serverseitigen Code geschrieben, ist das ein Problem?**
Da diese beiden Callbacks in `Tutisella().init()` liegen, laufen sie nur auf dem Server. Schreibvorgänge in Dateien und Datenbankoperationen kannst du hier bedenkenlos ausführen.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| Automatische Kompilierung und Live-Reload | `isDebugMode: true` |
| Framework-Meldungen auf Türkisch stellen | `systemLanguage: .trTR` |
| Client-Logs verarbeiten | `onClientLOG: (log) { ... }` |
| Client-Fehler abfangen | `onClientError: (error) { ... }` |
| Logs vom Browser an den Server senden | `print(...)` in Client-Ereignissen |