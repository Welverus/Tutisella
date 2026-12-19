# Mehrsprachigkeit (Lang)

Wenn du deine Anwendung in mehreren Sprachen anbieten möchtest, erschwert das manuelle Kopieren von Texten in jede einzelne Seite die Wartung. Außerdem müssen für jede Sprache eigene Seitenpfade eingerichtet, Weiterleitungen anhand der Browsersprache vorgenommen und die Sitemap (`sitemap.xml`) aktualisiert werden.

Tutisella! vereint diesen gesamten Prozess mithilfe von JSON-Wörterbüchern unter `assets/lang/`, automatischen Routen mit Sprachpräfix und der Klasse `Lang` in einem einzigen System.

## 1. Sprachdateien vorbereiten

Erstelle im Ordner `assets/lang/` im Projektstamm für jeden unterstützten Sprachcode eine JSON-Datei.

Zum Beispiel `assets/lang/tr.json`:

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

Und `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

Die Dateinamen müssen den kleingeschriebenen Sprachcodes (`tr.json`, `en.json`, `de.json`) entsprechen.

## 2. Sprachen in `init()` aktivieren

Um die Sprachen zu aktivieren, übergib die Parameter `languages` und `defaultLanguage` an `Tutisella().init`.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .trTR,
    defaultLanguage: 'tr',
    languages: ['tr', 'en', 'de'],
  );
}
```

| Parameter | Typ | Beschreibung |
|---|---|---|
| `languages` | `List<String>` | Liste der unterstützten Sprachcodes. Ist sie leer, ist Mehrsprachigkeit deaktiviert. |
| `defaultLanguage` | `String?` | Standard-Fallback-Sprachcode. Wird er nicht angegeben, wird das erste Element der Liste gewählt. |
| `systemLanguage` | `PrintLang` | Legt die Sprache der Konsolenprotokolle von Tutisella!-Server und Compiler fest. |

### Optionen für `systemLanguage` (`PrintLang`)

Für Entwickler-Konsolenausgaben werden folgende Sprachen standardmäßig unterstützt: `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 3. Texte lesen und Sprache wechseln (`Lang`)

Verwende beim Lesen von Texten innerhalb von Seiten und Schemas `Lang.get` statt fester Zeichenketten.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

Wenn der gewünschte Schlüssel in der aktiven Sprachdatei nicht gefunden wird, sucht Tutisella! zuerst im Wörterbuch von `defaultLanguage` und gibt den Schlüssel selbst zurück, falls er auch dort fehlt. So entsteht durch fehlende Übersetzungen kein leerer Bildschirm.

### Verfügbare `Lang`-Mitglieder

| Mitglied | Typ | Beschreibung |
|---|---|---|
| `Lang.current` | `String` | Der aktuell aktive Sprachcode (z. B. `"tr"`, `"en"`). |
| `Lang.defaultCode` | `String` | Der als Fallback definierte Standardsprachcode. |
| `Lang.supported` | `List<String>` | Liste der definierten unterstützten Sprachcodes. |
| `Lang.get(key, [params])` | `String` | Liest die Übersetzung aus dem Wörterbuch und füllt `{param}`-Platzhalter aus. |
| `Lang.set(code)` | `Future<bool>` | Wechselt die aktive Sprache im Browser und navigiert zur entsprechenden Sprachadresse. |

Um die Sprache im Browser über eine Schaltfläche oder Auswahl zu wechseln, genügt der Aufruf von `Lang.set`:

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` behält den Pfad der aktuellen Seite bei und aktualisiert nur das vorangestellte Sprachpräfix (z. B. Wechsel von `/tr/docs` zu `/en/docs`).

## 4. Weiterleitung, `handle` und SEO

Sobald die Liste `languages` definiert ist, übernimmt Tutisella! automatisch folgende Aufgaben:

- **Automatische Weiterleitung:** Ruft ein Benutzer `/` oder `/docs` ohne Sprachpräfix auf, wird der `Accept-Language`-Header des Browsers ausgewertet; die erste passende Sprache (oder `defaultLanguage`, falls keine passt) wird ausgewählt und eine Weiterleitung auf `/tr` bzw. `/en/docs` durchgeführt.
- **Kompatibilität mit `handle`:** Bevor `handle` auf dem Server aufgerufen wird, entfernt Tutisella! das vorangestellte Sprachpräfix aus dem Pfad. Bei einer Anfrage an `/tr/docs/theme` enthält `request.url.pathSegments` in `handle` also direkt `['docs', 'theme']`; du musst kein separates `if/switch` für jede Sprache schreiben.
- **SEO und `sitemap.xml`:** Das `lang`-Attribut des HTML-Dokuments wird auf die aktive Sprache gesetzt und `sitemap.xml` wird automatisch für jede Seite in allen Sprachen generiert.

## 5. Server und Client

`Lang.get`, `Lang.current`, `Lang.defaultCode` und `Lang.supported` funktionieren auf dem Server und im Browser identisch. Das aktive Sprachwörterbuch wird vom Server sicher an die Seite übertragen.

`Lang.set` hingegen funktioniert nur im Browser. Wird es auf dem Server aufgerufen, schreibt es eine Warnung ins Protokoll und gibt `false` zurück.

## 6. Häufige Fehler

**Obwohl ich `assets/lang/en.json` erstellt habe, erscheinen die Übersetzungen nicht.**
Stelle sicher, dass `'en'` in `Tutisella().init` zur Liste `languages: ['tr', 'en']` hinzugefügt wurde und die JSON-Datei ein gültiges JSON-Objekt (`{...}`) enthält.

**`Lang.get('hallo')` zeigt auf dem Bildschirm nur `'hallo'` an.**
Das bedeutet, dass der Schlüssel weder in der aktiven Sprachdatei noch in der Standardsprachdatei gefunden wurde. Überprüfe die Schreibweise des Schlüssels in der JSON-Datei.

**Ich habe versucht, `/tr/docs` in `handle` abzufangen, aber es hat nicht funktioniert.**
Tutisella! entfernt das Sprachpräfix automatisch vor dem Aufruf von `handle`. Du solltest die Pfadprüfung ohne Sprachcode über `/docs` durchführen.

**In einem Text mit Parameter wurde `{name}` nicht ersetzt.**
Stelle sicher, dass der in `Lang.get('welcome_user', {'name': 'Ada'})` übergebene Schlüssel exakt mit dem Namen in den geschweiften Klammern in der JSON-Datei übereinstimmt.

## Zusammenfassung

| Bedarf | Verwendung |
|---|---|
| Wörterbuchdateien ablegen | `assets/lang/<code>.json` |
| Mehrsprachigkeit aktivieren | `Tutisella().init(..., languages:, defaultLanguage:)` |
| Sprache der Konsolenprotokolle wählen | `systemLanguage: .trTR` |
| Übersetzungstext lesen | `Lang.get('schluessel', {'param': wert})` |
| Aktive Sprache wechseln | `await Lang.set('en')` |
| Aktive und unterstützte Sprachen abfragen | `Lang.current`, `Lang.supported` |
