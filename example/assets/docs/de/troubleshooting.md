# Häufige Fehler

Die Ursache vieler Fehler, die während der Entwicklung auftreten, liegt in der Trennung zwischen Server und Client sowie in der reaktiven Arbeitsweise von Tutisella!. Auf dieser Seite findest du die häufigsten Fehlermeldungen und ihre Lösungen nach Themenbereichen geordnet.

## 1. Kompilierungs- und Sicherheitsfehler

### `Sie müssen Ihre Seiten in app.dart definieren.`

Der Compiler sucht neben deiner Einstiegsdatei (wie `bin/example.dart`) nach einer Datei `app.dart` und darin nach einer Funktion `pages()`. Lege die Datei `app.dart` in denselben Ordner wie deine Einstiegsdatei und exportiere die Funktion `List<Page> pages()`.

### `[SECURITY] Konfliktdatei` und `Sicherheitsprüfung fehlgeschlagen`

Das bedeutet, dass dieselbe Datei sowohl vom Server (`main`) als auch vom Client (`app.dart`) importiert wurde. Tutisella! bricht die Kompilierung ab, um zu verhindern, dass vertrauliche Serverinformationen in den Browser gelangen.

- Wenn die Datei nur auf dem Server verwendet wird, entferne den Import aus `app.dart` oder den Seiten.
- Wenn die Datei ein Datenmodell oder ein Hilfsmittel ist, das auf beiden Seiten verwendet werden soll, füge sie zur Liste `sharedFiles` hinzu.

```dart
Tutisella().init(
  pages,
  sharedFiles: [
    'app/shared/models.dart',
  ],
);
```

Pfade werden relativ zum Verzeichnis der Einstiegsdatei aufgelöst. Bei `bin/my_app.dart` als Einstieg wird die Datei `bin/app/shared/models.dart` mit `app/shared/models.dart` angegeben.

### Fehler mit `dart:io` oder `shelf` auf der Clientseite

`app.dart` und Seiten werden nach JavaScript kompiliert. In diesen Dateien können `dart:io`, `shelf`, `File` oder `FileUpload` nicht verwendet werden. Verschiebe Serveroperationen in `handle` und rufe sie vom Browser aus mit `Client.send(...)` auf.

## 2. Zustands- und UI-Fehler

### Der Zähler steigt nicht oder die Variable wird nicht aktualisiert

Du hast die Zustandsvariable innerhalb der Funktion `builder` definiert. Bei jedem Aufruf von `setState()` wird `builder` von vorn ausgeführt und die Variable zurückgesetzt. Verschiebe die Variable außerhalb von `builder`.

### Die Variable hat sich geändert, aber die Anzeige nicht

Du hast vergessen, nach der Änderung `setState()` aufzurufen. Das Aktualisieren der Variable allein aktualisiert nicht die Anzeige.

### `State('id')` bewirkt nichts

- Möglicherweise hast du dem Block keinen Parameter `id` gegeben.
- Die angegebene `id` könnte falsch geschrieben sein oder der Block befindet sich gerade nicht auf der Seite. Überprüfe dies mit `State('id').exists()`.

### Ich habe `setState()` aufgerufen, aber der mit `State` geänderte Text kehrt nicht in den alten Zustand zurück

Änderungen über `State` sind dauerhaft und haben Vorrang vor der Ausgabe von `builder`. Rufe `State('id').reset()` auf, um den Block in seinen ursprünglichen Zustand zurückzusetzen.

### Die Seite friert ein oder der Browser hängt sich auf

Du hast `setState()` direkt innerhalb von `builder` aufgerufen. Dies löst eine endlose Neuzeichnungsschleife aus. `setState()` darf nur bei einem Button-Klick, einem Eingabeereignis oder nach asynchronen Vorgängen innerhalb von `pageStarted` aufgerufen werden.

### Beim Absenden des Formulars wird die Seite vollständig neu geladen

Du hast vergessen, in der ersten Zeile des `onSubmit`-Handlers in `.form` `details.preventDefault()` hinzuzufügen.

## 3. Server-, Anfrage- und Navigationsfehler

### `getPage kann nur innerhalb von handle verwendet werden.`

`Server.getPage(...)` darf nur innerhalb von `Tutisella().init(..., handle: (request) { ... })` aufgerufen werden.

### `Anfrage- und Seitenadresse stimmen nicht überein.` (`400`)

Wenn du in `handle` `Server.getPage('/baska-yol')` aufrufst, muss dieser Pfad mit der Adresse der eingehenden Anfrage übereinstimmen. Um auf eine andere Adresse umzuleiten, verwende im Browser `Navigator.goPage('/baska-yol')` oder eine HTTP-Weiterleitung (`Response.found(...)`).

### `[NAVIGATOR] Navigator kann nur im Browser verwendet werden.`

Du hast Methoden wie `Navigator.goPage` oder `Navigator.backPage` im Servercode oder während der Ausführung von `builder` aufgerufen. Verwende diese nur in Klick-Ereignissen oder innerhalb von `pageStarted`.

### `Seiten- und JavaScript-Versionen stimmen nicht überein.`

Eine alte HTML-Seite, die noch im Browser geöffnet ist, steht im Konflikt mit der neu kompilierten `main.js`. Führe im Browser ein hartes Neuladen der Seite durch (`Ctrl + Shift + R`).

## 4. Sitzungs- und Speicherfehler

### `Session.setSession` schreibt nicht in den Browser

`Session.setSession` und `Session.removeSession` funktionieren aus Sicherheitsgründen nur bei `POST`-, `PUT`-, `PATCH`- und `DELETE`-Anfragen. Beim Öffnen einer Seite mit `GET` wird keine Sitzung geschrieben. Sende vom Client eine `POST`-Anfrage mit `Client.send(...)` und schreibe sie in `handle`.

### Im Browser gibt `Session.getSession` immer `null` zurück

`Session`-Cookies werden als `HttpOnly` markiert; der Code im Browser kann dieses Cookie nicht lesen. Lies den Wert auf dem Server in `handle` aus und sende ihn mit `Server.getPage(..., data: ...)` an die Seite.

### `TutisellaDB` gibt auf dem Server leer zurück und gibt eine Warnung aus

`TutisellaDB` verwendet die `IndexedDB`-Datenbank des Browsers und funktioniert nicht auf dem Server. Lies die Daten innerhalb von `pageStarted` aus und zeige sie mit `setState()` auf dem Bildschirm an.

## 5. Datei-Upload und Assets

### Beim Aufrufen der hochgeladenen Datei erhalte ich `403`

`UploadApproval()` verwendet standardmäßig `FileAccess.conditional`. Wenn die Datei öffentlich zugänglich sein soll, gib `UploadApproval(access: .public)` an; wenn der Zugriff bedingt sein soll, füge die Funktion `onAccess` in `FileUpload` hinzu.

### `pickFile()` oder `showFilePicker()` hat `null` zurückgegeben

- Der Benutzer hat möglicherweise den Dialog abgebrochen.
- Die Dateiendung liegt außerhalb von `allowedExtensions` oder ist in `FileRules.defaultBlocked` enthalten.
- Die Dateigröße hat das Limit `maxFileSize` überschritten.
- `FileUpload` ist auf dem Server nicht definiert oder `onAuthorize` / `onApprove` hat abgelehnt.

### `Das Upload-Verzeichnis steht im Konflikt mit öffentlichen Dateiverzeichnissen.`

Du hast als `FileUpload.directory` `assets` oder einen Ordner innerhalb von `assets` angegeben. Verwende einen separaten Ordnernamen wie `.uploads`.

### `Assets.read` oder eine Bilddatei wird nicht gefunden

Statische Dateien im Projekt müssen im Ordner `assets/` im Projektstammverzeichnis liegen. Gib bei der Verwendung auf der Seite den Pfad in der Form `Assets.get('images/logo.png')` ohne das Präfix `assets/` an oder verwende direkt die Adresse `/assets/...`.

## 6. SEO, statischer Export und Veröffentlichung

### `/sitemap.xml` gibt `404` zurück

`isDebugMode: true` ist aktiviert oder im globalen `Seo` wurde keine gültige `siteUrl` (`https://...`) definiert.

### In `robots.txt` steht ständig `Disallow: /`

Wenn `isDebugMode: true` gesetzt ist, wird sie automatisch gesperrt, um Suchmaschinen zu blockieren. Setze in der Produktion `isDebugMode: false`.

### `build/static` wurde nicht erstellt

`isDebugMode: false` muss gesetzt sein und auf den zu exportierenden Seiten muss `exportStatic: true` definiert sein. Dynamische Pfade (`/docs/:id`) können nicht statisch exportiert werden.

### Der Server ist über das Netzwerk oder von einem anderen Gerät aus nicht erreichbar

Wenn `isDebugMode: true` ist, lauscht der Server nur auf `127.0.0.1`. Verwende für den externen Zugriff `isDebugMode: false`.

## Zusammenfassung

| Symptom | Erste Anlaufstelle |
|---|---|
| Kompilierung gestoppt (`SECURITY`) | Durchsickern einer Serverdatei an den Client und `sharedFiles` |
| Benutzeroberfläche wird nicht aktualisiert | Variable außerhalb von `builder` und `setState()` |
| `Session` wird nicht geschrieben | `POST`-Anfrage und `Client.send()` |
| `403` bei Datei | `FileAccess.public` oder `onAccess` |
| Problem mit Sitemap und Veröffentlichung | `isDebugMode: false` und `Seo.siteUrl` |