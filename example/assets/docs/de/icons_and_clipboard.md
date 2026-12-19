# Symbole und Zwischenablage

Für jedes Symbol auf der Benutzeroberfläche musst du keine externen Dateien oder Schriftpakete hinzufügen. Tutisella! bietet von Haus aus über 1500 fertige Vektorsymbole und eine einfache Klasse `Clipboard` für den Zugriff auf die Zwischenablage des Browsers.

| Werkzeug | Wofür ist es da? |
|---|---|
| `Icons` und `.icon()` | Zeigt fertige Vektorsymbole (`svg`) an. |
| `Clipboard` | Kopiert Text in die Zwischenablage, liest Text daraus und leert sie. |

## 1. Symbole (Icons)

Um ein Symbol anzuzeigen, wird `Block.icon(...)` oder kurz `.icon(...)` verwendet.

```dart
.icon(
  Icons.user,
  size: 28,
  color: Colors.turquoise,
)
```

| Parameter | Standard | Beschreibung |
|---|---|---|
| `icon` | erforderlich | Ein aus der Klasse `Icons` ausgewähltes `IconData`-Symbol. |
| `id` | `null` | Die Kennung des Blocks. |
| `weight` | `.regular` | Strichstärke und Stil des Symbols (`IconWeight`). |
| `size` | `24` | Breite und Höhe (in Pixeln). |
| `color` | `null` | Symbolfarbe. Wenn leer, übernimmt es die Textfarbe des übergeordneten Blocks. |
| `label` | `null` | Barrierefreiheitsbeschreibung für Screenreader. |
| `decoration` | `null` | Zusätzliche CSS-Eigenschaften. |
| `attributes` | `null` | HTML-Attribute und Ereignisse. |
| `onClick` | `null` | Klick-Ereignis. |

> Wenn du `color` nicht angibst, verwendet das Symbol `currentColor`. Wenn du es also in einen Button oder Text einfügst, übernimmt es automatisch die Farbe seiner Umgebung.

### Symbolstärken (IconWeight)

Jedes Symbol steht in sechs verschiedenen Stärken und Darstellungen zur Verfügung.

| Wert | Beschreibung |
|---|---|
| `IconWeight.regular` | Standard-Linienstärke (Standardwert). |
| `IconWeight.thin` | Dünne Linien. |
| `IconWeight.light` | Leichte Linien. |
| `IconWeight.bold` | Dicke Linien. |
| `IconWeight.fill` | Ausgefüllt. |
| `IconWeight.duotone` | Zweifarbig (mit halbtransparenter Füllung). |

```dart
.row(
  gap: .px(12),
  contents: [
    .icon(Icons.heart, weight: .thin),
    .icon(Icons.heart, weight: .regular),
    .icon(Icons.heart, weight: .bold),
    .icon(Icons.heart, weight: .fill, color: Color(0xEF4444)),
    .icon(Icons.heart, weight: .duotone, color: Colors.turquoise),
  ],
)
```

### Symbole in Buttons verwenden

In `.button(...)` kannst du über `contents` ein Symbol und Text platzieren.

```dart
.button(
  contents: [
    .icon(Icons.trash, size: 18),
    .span('Löschen'),
  ],
  onClick: (details) {
    print('Gelöscht.');
  },
)
```

### Barrierefreiheit

Wenn das Symbol nur zur visuellen Dekoration dient, kann `label` leer gelassen werden (es wird vor Screenreadern verborgen). Wenn das Symbol eigenständig eine Bedeutung trägt (zum Beispiel ein Button, der nur aus einem Symbol besteht), musst du `label` angeben.

```dart
.icon(
  Icons.magnifyingGlass,
  size: 20,
  label: 'Suchen',
)
```

## 2. Zwischenablage (Clipboard)

Die Klasse `Clipboard` ermöglicht es dir, Text in die Systemzwischenablage des Benutzers zu schreiben, Text aus der Zwischenablage zu lesen und sie zu leeren.

| Methode | Rückgabewert | Beschreibung |
|---|---|---|
| `Clipboard.copy(text)` | `Future<bool>` | Kopiert den angegebenen Text in die Zwischenablage. Gibt bei Erfolg `true` zurück. |
| `Clipboard.paste()` | `Future<String?>` | Liest den Text aus der Zwischenablage. Gibt bei einem Fehler `null` zurück. |
| `Clipboard.clear()` | `Future<bool>` | Leert die Zwischenablage mit einem leeren Text. |

### In die Zwischenablage kopieren

```dart
bool copied = false;

Page(
  path: '/',
  builder: (data) => [
    .button(
      contents: [
        .icon(copied ? Icons.check : Icons.copy, size: 18),
        .span(copied ? 'Kopiert' : 'Link kopieren'),
      ],
      onClick: (details) async {
        final ok = await Clipboard.copy('https://welverus.com');
        if (ok) {
          copied = true;
          setState();
          showSuccessToast('In die Zwischenablage kopiert.');
        } else {
          showErrorToast('Berechtigung zum Kopieren nicht erteilt.');
        }
      },
    ),
  ],
)
```

### Aus der Zwischenablage lesen und sie leeren

```dart
.row(
  gap: .px(8),
  contents: [
    .button(
      contents: [
        .icon(Icons.clipboard, size: 18),
        .span('Einfügen'),
      ],
      onClick: (details) async {
        final text = await Clipboard.paste();
        if (text != null) {
          State('code-input').setValue(text);
        }
      },
    ),
    .button(
      text: 'Zwischenablage leeren',
      onClick: (details) async {
        await Clipboard.clear();
        showInfoToast('Zwischenablage geleert.');
      },
    ),
  ],
)
```

### Browserberechtigungen und Sicherheitsregeln

Browser wenden zum Schutz der Zwischenablage zwei Regeln an:

- Der Zugriff auf die Zwischenablage funktioniert nur über sichere Verbindungen (`https://` oder `http://localhost` für die lokale Entwicklung).
- Beim Aufruf von `Clipboard.paste()` fragt der Browser den Benutzer nach der Berechtigung zum Lesen der Zwischenablage. Lehnt der Benutzer ab, wird `null` zurückgegeben.
- Rufe Operationen auf der Zwischenablage nicht beim Laden der Seite auf, sondern innerhalb einer direkten Interaktion wie dem Klick auf einen Button durch den Benutzer.

## 3. Server und Client

- **Symbole** werden auf dem Server direkt als SVG-HTML-Code erzeugt und funktionieren auf beiden Seiten.
- **Die Zwischenablage (`Clipboard`)** funktioniert nur im Browser. Wird sie auf dem Server aufgerufen, wird ein Warnprotokoll geschrieben; für `copy` und `clear` wird `false` und für `paste` `null` zurückgegeben.

## 4. Häufige Fehler

**`Clipboard.copy` oder `paste` gibt immer `false` / `null` zurück.**
Die Website wurde möglicherweise über `http://` auf einer nicht lokalen Domain geöffnet, oder der Benutzer hat die Berechtigung für die Zwischenablage abgelehnt. Verwende lokal `http://localhost:8884`, im Live-Betrieb `https://`, und führe den Aufruf direkt in einem Klick-Ereignis aus.

**Die Symbolfarbe passt nicht zum Button oder Text.**
Wenn du den Parameter `color` manuell angegeben hast, überschreibt er die Farbe des übergeordneten Blocks. Lass den Parameter `color` leer, damit er die Farbe des übergeordneten Blocks übernimmt.

**Ich finde das gesuchte Symbol in `Icons` nicht.**
Tutisella! verwendet das Phosphor-Icon-Set. Die Symbolnamen sind in CamelCase mit kleinem Anfangsbuchstaben formatiert (`magnifyingGlass`, `house`, `arrowRight`).

## Zusammenfassung

| Anforderung | Verwenden |
|---|---|
| Ein Symbol auf dem Bildschirm platzieren | `.icon(Icons.user, size: 24)` |
| Den Symbolstil auswählen | `weight: .bold`, `.fill`, `.duotone` |
| Text in die Zwischenablage kopieren | `await Clipboard.copy('Text')` |
| Text aus der Zwischenablage lesen | `await Clipboard.paste()` |
| Die Zwischenablage leeren | `await Clipboard.clear()` |