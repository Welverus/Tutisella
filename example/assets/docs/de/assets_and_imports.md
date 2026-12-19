# Assets und Importe

Eine Website besteht nicht nur aus Dart-Code; auch Bilder, JSON-Dokumente, Markdown-Dateien, Schriftarten sowie externe CSS- und JS-Dateien gehören zur Anwendung.

Tutisella! stellt die Klasse `Assets` zum Lesen und Bereitstellen von Projektdateien sowie die Klasse `Import` zum Einbinden externer oder lokaler Ressourcen in den `head`-Bereich der Seite bereit.

## 1. Statische Dateien bereitstellen (Assets.get)

Der Ordner `assets/` im Projektstamm wird beim Start des Servers automatisch über den Pfad `/assets/...` öffentlich zugänglich gemacht.

```dart
Block.image(
  '/assets/images/logo.png',
  alt: 'Logo',
)
```

Wenn ein Dateiname Leerzeichen oder Sonderzeichen enthält, kannst du den Helfer `Assets.get` verwenden, um die URL sicher zu kodieren.

```dart
final url = Assets.get('images/kapak görseli.png');
```

Dieser Aufruf erzeugt die Adresse `/assets/images/kapak%20g%C3%B6rseli.png`.

## 2. Dateien und JSON lesen (`readFile` und `readJson`)

`Assets` bietet zwei asynchrone Methoden zum Lesen von Text- und JSON-Dateien aus dem Ordner `assets/`.

```dart
final markdown = await Assets.readFile('docs/quick_started.md');
final items = await Assets.readJson('docs.json') as List;
```

| Methode | Rückgabe | Beschreibung |
|---|---|---|
| `Assets.get(path)` | `String` | Erzeugt eine sichere `/assets/...`-Adresse für den angegebenen Dateipfad. |
| `Assets.readFile(path)` | `Future<String>` | Liest die Datei als Text. |
| `Assets.readJson(path)` | `Future<dynamic>` | Liest die Datei und dekodiert sie mit `jsonDecode`. |

> Aus Sicherheitsgründen sind Pfade mit `..`, `.`, `\` oder `:` nicht erlaubt; bei einem ungültigen Pfad wird ein `ArgumentError` ausgelöst.

### Unterschied von `Assets` auf Server und Client

`Assets.readFile` und `Assets.readJson` funktionieren in beiden Umgebungen, nutzen im Hintergrund jedoch unterschiedliche Mechanismen:

- **Auf dem Server:** Liest direkt aus dem Dateisystem im Ordner `assets/` und liefert das Ergebnis zurück. Daten vor dem Rendern der Seite in `handle` zu lesen und über `Server.getPage(..., data: ...)` weiterzugeben, ist sowohl schneller als auch vorteilhaft für Suchmaschinen, da der fertige Inhalt bereits im ersten HTML enthalten ist.
- **Auf dem Client (im Browser):** Lädt die Datei über eine `GET`-Anfrage (`fetch`) an `/assets/...` herunter.

Um auf Client-Seite nicht bei jedem Neuaufbau der Seite erneut `fetch` auszuführen, solltest du den Lesevorgang in `initState` platzieren und `setState()` aufrufen oder die Daten direkt serverseitig über `handle` mittels `data` übergeben.

## 3. Integrierte Paket-Assets (`getTutisellaAsset`)

Um serverseitig auf das mitgelieferte Logo oder integrierte Ressourcen des Tutisella!-Pakets zuzugreifen, wird `getTutisellaAsset` verwendet.

```dart
final path = await getTutisellaAsset('images/logo/tutisella-logo-4096x4096.svg');
```

Im Browser werden diese integrierten Dateien unter dem Präfix `/_tutisella/assets/...` bereitgestellt. Das Standardlogo ist beispielsweise über `/_tutisella/assets/images/logo/tutisella-logo-4096x4096.svg` erreichbar.

## 4. Ressourcen zur Seite hinzufügen (`Import`)

Um einer Seite eine benutzerdefinierte Google Font, eine lokale Schriftart, externes CSS, JavaScript oder ein Favicon hinzuzufügen, kannst du die Liste `imports` in `Page` verwenden.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
    Import.localFont('OzelFont', 'fonts/ozel.woff2', weight: 600),
    Import.css('/assets/styles/custom.css'),
    Import.js('/assets/scripts/analytics.js'),
    Import.favicon('/assets/favicon.ico'),
  ],
  builder: (_) => [
    .h1('Benutzerdefinierte Ressourcen'),
  ],
)
```

| Konstruktor | Beschreibung |
|---|---|
| `Import.googleFont(name, {weights})` | Lädt eine Schriftart über Google Fonts mit `display=swap`. |
| `Import.localFont(name, path, {weight, italic})` | Erzeugt eine `@font-face`-Regel für eine lokale Schriftartdatei in `assets/`. |
| `Import.css(url)` | Bindet eine externe oder lokale CSS-Stylesheet-Datei in die Seite ein. |
| `Import.js(url, {defer = true})` | Bindet eine JavaScript-Datei ein. Standardmäßig wird `defer` hinzugefügt. |
| `Import.favicon(url)` | Fügt der Seite ein benutzerdefiniertes Tab-Symbol hinzu. |

`Import.localFont` erwartet als zweiten Parameter den Dateipfad relativ zum Ordner `assets/` (z. B. `fonts/ozel.woff2`) und erstellt die Adresse automatisch über `Assets.get`.

## 5. Häufige Fehler

**Ich habe `Assets.readFile('/assets/docs/a.md')` geschrieben, aber die Datei wird nicht gefunden.**
`Assets.readFile` und `Assets.readJson` beginnen bereits innerhalb des Ordners `assets/`. Gib den Pfad ohne vorangestelltes `/assets/` als `'docs/a.md'` oder `'docs.json'` an.

**Der Aufruf von `Assets.readJson` wird im Browser bei jedem Klick erneut ausgeführt.**
Wenn das Lesen direkt im Körper von `builder` steht, wird bei jedem `setState()` eine neue Netzwerkanfrage ausgelöst. Lies die Daten serverseitig in `handle` und übergib sie per `data`, oder lade sie einmalig in `initState`.

**Ich habe `Import.localFont` hinzugefügt, aber die Schriftart wird nicht angezeigt.**
`Import.localFont` macht die Datei lediglich der Seite bekannt. Damit der Text diese Schriftart nutzt, musst du zusätzlich in `TutisellaTheme` oder `Decoration` `fontFamily: .named('OzelFont')` angeben.

**Ich habe ein neues Bild in den Ordner `assets/` gelegt, aber der Server liefert 404.**
Beim Start des Servers muss der Ordner `assets/` vorhanden sein. Stelle sicher, dass neu hinzugefügte Ordner erkannt werden, und beachte nach `assets/` die exakte Groß- und Kleinschreibung im Pfad.

## Zusammenfassung

| Bedarf | Verwendung |
|---|---|
| Bild- oder Medienadresse erzeugen | `Assets.get('images/a.png')` |
| Text- oder Markdown-Datei lesen | `await Assets.readFile('docs/giris.md')` |
| JSON-Daten lesen | `await Assets.readJson('data.json')` |
| Pfad eines integrierten Paket-Assets ermitteln | `await getTutisellaAsset('...')` |
| Google Fonts laden | `Import.googleFont('...')` |
| Lokale Schriftart laden | `Import.localFont('Name', 'fonts/a.woff2')` |
| Benutzerdefiniertes CSS oder JS einbinden | `Import.css(...)` / `Import.js(...)` |
