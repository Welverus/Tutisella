# Theme

In einer Webanwendung für jede Überschrift, jeden Button und jede Karte einzeln dieselben Farben und Schriftarten festzulegen, ist sowohl mühsam als auch schwer zu warten. Wenn du eine Farbe ändern möchtest, musst du Dutzende Dateien aktualisieren.

Tutisella! löst dieses Problem mit der Klasse `TutisellaTheme`. Du kannst den Seitenhintergrund, die Hauptfarbe, die Schriftarten, den dunklen oder hellen Modus sowie das gemeinsame Erscheinungsbild aller grundlegenden Blöcke an einem einzigen Ort verwalten.

## 1. Theme erstellen und einer Seite zuweisen

In der einfachsten Form definierst du ein Theme und übergibst es der Seite über den Parameter `theme`.

```dart
import 'package:tutisella/tutisella.dart';

final theme = TutisellaTheme(
  background: Color(0x0A0A0A),
  primary: Colors.turquoise,
  onPrimary: Color(0x171717),
  surface: Color(0x171717),
  secondSurface: Color(0x262626),
  textColor: Color(0xFAFAFA),
  secondaryTextColor: Color(0xA1A1A1),
  colorScheme: .dark,
);
```

Anschließend kannst du dieses Theme auf allen gewünschten Seiten verwenden.

```dart
Page(
  path: '/',
  theme: theme,
  builder: (_) => [
    .h1('Startseite'),
    .p('Die Theme-Farben werden automatisch angewendet.'),
    .button(text: 'Weiter'),
  ],
)
```

Du kannst das Theme in einer gemeinsamen Datei oder in `app.dart` definieren und an alle deine Seiten übergeben. So wirkt sich eine einzige Farbänderung auf deine gesamte Anwendung aus.

## 2. Farbparameter

`TutisellaTheme` bietet acht grundlegende Farbparameter, die das Farbschema der Anwendung bilden.

| Parameter | Typ | Beschreibung |
|---|---|---|
| `background` | `Color?` | Hintergrundfarbe der Seite. |
| `primary` | `Color?` | Hauptakzentfarbe. Wird für Buttons und Links verwendet. |
| `onPrimary` | `Color?` | Textfarbe auf der Hauptakzentfarbe. |
| `surface` | `Color?` | Hintergrundfarbe von Karten, Fenstern und Benachrichtigungen. |
| `secondSurface` | `Color?` | Hintergrund für sekundäre Bereiche, Codeblöcke und hervorgehobene Zeilen. |
| `textColor` | `Color?` | Haupttextfarbe. |
| `secondaryTextColor` | `Color?` | Farbe für Hilfstexte und Platzhalter. |
| `borderColor` | `Color?` | Farbe für Rahmen und Trennlinien. |

Diese Werte werden der Seite als CSS-Variablen hinzugefügt. Wenn du keinen Wert angibst, verwendet Tutisella! Standardwerte, die sich sowohl an den hellen als auch an den dunklen Modus anpassen.

| Parameter | Erzeugte CSS-Variable |
|---|---|
| `background` | `--tutisella-background` |
| `primary` | `--tutisella-primary` |
| `onPrimary` | `--tutisella-on-primary` |
| `surface` | `--tutisella-surface` |
| `secondSurface` | `--tutisella-second-surface` |
| `textColor` | `--tutisella-text` |
| `secondaryTextColor` | `--tutisella-secondary-text` |
| `borderColor` | `--tutisella-border` |

Bei Bedarf kannst du diese Variablen auch direkt innerhalb einer eigenen `Decoration` verwenden.

## 3. Dunkler und heller Modus

In Tutisella! gibt es zwei Einstellungen zur Steuerung des hellen und dunklen Designs: `colorScheme` in `TutisellaTheme` und `isDarkTheme` in `Page`.

### ColorScheme

`colorScheme` teilt dem Browser und den Standardfarben mit, in welchem Farbschema die Seite betrieben werden soll.

| Wert | Beschreibung |
|---|---|
| `.dark` | Erzwingt das dunkle Schema. Standardmäßig aktiv. |
| `.light` | Erzwingt das helle Schema. |
| `.lightDark` | Passt sich der Betriebssystemeinstellung des Nutzers an. |
| `.normal` | Verwendet das Standardverhalten des Browsers. |
| `.onlyLight` | Wendet ausschließlich das helle Schema an. |
| `.onlyDark` | Wendet ausschließlich das dunkle Schema an. |

### isDarkTheme

Der Parameter `isDarkTheme` der Klasse `Page` hat standardmäßig den Wert `true`. Wenn die Seite als dunkel markiert ist, werden im `head`-Bereich des HTML-Dokuments die entsprechenden Metadaten für Browser und Dark-Mode-Erweiterungen hinzugefügt.

Wenn du ein helles Theme einrichtest, solltest du sowohl `colorScheme` als auch `isDarkTheme` gemeinsam aktualisieren.

```dart
final lightTheme = TutisellaTheme(
  background: Color(0xFFFFFF),
  primary: Color(0x111111),
  onPrimary: Color(0xFFFFFF),
  surface: Color(0xF5F5F5),
  textColor: Color(0x111111),
  secondaryTextColor: Color(0x666666),
  borderColor: Color(0xE5E5E5),
  colorScheme: .light,
);

Page(
  path: '/',
  isDarkTheme: false,
  theme: lightTheme,
  builder: (_) => [
    .h1('Helles Theme'),
    .p('Die Seite wird im hellen Farbschema angezeigt.'),
  ],
)
```

Um dich an die Systemeinstellung des Nutzers anzupassen, kannst du `colorScheme: .lightDark` angeben und ohne eigene Farbangaben von den integrierten Hell-Dunkel-Farbübergängen von Tutisella! profitieren.

## 4. Schriftarten

Tutisella! liefert standardmäßig die Schriftarten `Geist Sans`, `Geist Mono` und `Poppins` direkt mit. Dafür wird keine externe Adresse benötigt.

Um die allgemeine Schriftart der Seite zu ändern, kannst du den Parameter `fontFamily` verwenden.

```dart
final theme = TutisellaTheme(
  fontFamily: .sansSerif,
);
```

Wenn du einen bestimmten Schriftartnamen angeben möchtest, kannst du `FontFamily.named` verwenden. Um mehrere Schriftarten mit Ausweichschriften zu definieren, gibt es `FontFamily.fallbacks`.

```dart
final theme = TutisellaTheme(
  fontFamily: .fallbacks([
    .named('Ubuntu Mono'),
    .monospace,
  ]),
);
```

Wenn du eine Schriftart verwenden möchtest, die nicht auf dem System installiert ist, vergiss nicht, sie über `imports` auf der Seite zu laden.

```dart
Page(
  path: '/',
  imports: [
    Import.googleFont('Ubuntu Mono', weights: [400, 700]),
  ],
  theme: TutisellaTheme(
    fontFamily: .fallbacks([
      .named('Ubuntu Mono'),
      .monospace,
    ]),
  ),
  builder: (_) => [
    .h1('Benutzerdefinierte Schriftart'),
  ],
)
```

Um eine lokale Schriftartdatei zu laden, kannst du `Import.localFont('Schriftname', 'fonts/font.woff2')` verwenden.

### Vordefinierte FontFamily-Werte

| Wert | Entsprechung |
|---|---|
| `FontFamily.systemUi` | Systemschriftart des Betriebssystems |
| `FontFamily.sansSerif` | Allgemeine serifenlose Schriftart |
| `FontFamily.serif` | Serifenschriftart |
| `FontFamily.monospace` | Schriftart mit fester Laufweite |
| `FontFamily.uiSansSerif` | Serifenlose Benutzeroberflächen-Schriftart |
| `FontFamily.uiSerif` | Benutzeroberflächen-Serifenschriftart |
| `FontFamily.uiMonospace` | Benutzeroberflächen-Schriftart mit fester Laufweite |
| `FontFamily.uiRounded` | Abgerundete Benutzeroberflächen-Schriftart |

## 5. Blöcke zentral gestalten

Über Farben hinaus kannst du das Aussehen aller Überschriften, aller Buttons oder aller Eingabefelder einzeln über `TutisellaTheme` anpassen.

```dart
final theme = TutisellaTheme(
  primary: Colors.turquoise,
  onPrimary: Color(0x0A0A0A),
  h1: Decoration(
    fontSize: .px(40),
    letterSpacing: .px(-1),
  ),
  button: Decoration(
    borderRadius: .px(10),
    padding: .symmetric(vertical: 10, horizontal: 20),
  ),
  input: Decoration(
    borderRadius: .px(8),
  ),
);
```

Die hier angegebenen Stile werden mit Selektoren niedriger Priorität angewendet. Wenn du also einem beliebigen Block einen eigenen Parameter `decoration` übergibst, überschreibt der eigene Stil des Blocks immer den Theme-Stil.

### Anpassbare Bereiche

| Kategorie | Parameter |
|---|---|
| Allgemein | `body`, `text` |
| Texte | `h1`, `h2`, `h3`, `h4`, `h5`, `h6`, `paragraph` |
| Medien | `image`, `video`, `audio` |
| Formular und Interaktion | `button`, `input`, `checkbox`, `radio`, `range`, `select`, `textarea`, `form`, `label` |
| Tabelle | `table`, `tableHeader`, `tableRow`, `tableCell` |
| Navigation und Liste | `link`, `navigation`, `list`, `listItem` |
| Fenster und Karte | `dialog`, `modal`, `toast`, `popup`, `card` |

### Eigene CSS-Regeln (cssRules)

Wo die vorgefertigten Felder nicht ausreichen, kannst du die Map `cssRules` für Klassennamen oder Selektoren verwenden.

```dart
final theme = TutisellaTheme(
  cssRules: {
    '.ozel-kart': Decoration(
      backgroundColor: Color(0x1E1E1E),
      padding: .px(16),
      borderRadius: .px(12),
    ),
    '.ozel-kart:hover': Decoration(
      borderColor: Colors.turquoise,
    ),
  },
);
```

### Standardstile deaktivieren (useDefaults)

Tutisella! lädt zu Beginn ein modernes Basispaket an Stilen für `button`, `input`, `h1`, `p` und Fensterklassen sowie Standardschriftarten. Wenn du deine eigene CSS-Struktur komplett von Grund auf aufbauen möchtest, kannst du `useDefaults: false` angeben.

```dart
final rawTheme = TutisellaTheme(
  useDefaults: false,
);
```

Bei `useDefaults: false` werden die Standardschriftarten und vorgefertigten Komponentenstile nicht zur Seite hinzugefügt. Es werden nur die von dir definierten Farbvariablen, Komponentenstile und `cssRules` erzeugt.

## 6. Picker-Themes und Texte

Wenn du Datums-, Uhrzeit-, Farb- oder Wertauswahlen verwendest, kannst du auch deren Aussehen und Spracheinstellungen an das Theme binden.

```dart
final theme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 12,
  ),
  pickerTexts: PickerTexts(
    cancel: 'Abbrechen',
    confirm: 'Auswählen',
  ),
  pickerSettings: PickerSettings(
    language: 'de',
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Parameter | Typ | Beschreibung |
|---|---|---|
| `pickerTheme` | `PickerTheme` | Legt Farben, Schriftarten und Eckenradien der Picker fest. |
| `pickerTexts` | `PickerTexts` | Passt Texte wie Abbrechen, Bestätigen sowie Monats- und Tagesnamen an. |
| `pickerSettings` | `PickerSettings` | Konfiguriert Sprache, 24-Stunden-Format, ersten Tag der Woche und Datumsreihenfolge. |

## 7. Häufige Fehler

**Ich habe ein helles Theme erstellt, aber Formularfelder oder die Bildlaufleiste sind dunkel geblieben.**
Stelle sicher, dass du sowohl `isDarkTheme: false` in `Page` als auch `colorScheme: .light` in `TutisellaTheme` angegeben hast.

**Die benutzerdefinierte Schriftart wird nicht geladen.**
`FontFamily.named` teilt dem Browser nur mit, nach welcher Schriftart er suchen soll. Wenn die Schriftart nicht integriert ist, vergiss nicht, sie über `Import.googleFont(...)` oder `Import.localFont(...)` zur Seite hinzuzufügen.

**Ich habe die Button-Farbe im Theme geändert, aber mein Button hat sich nicht verändert.**
Wenn du im eigenen Parameter `decoration` des Buttons `backgroundColor` definiert hast, überschreibt diese Farbe den Stil aus dem Theme. Entferne den eigenen Hintergrund auf dem Block, damit der allgemeine Stil greift.

**Ich muss das Theme auf jeder Seite immer wieder neu schreiben.**
Definiere ein einziges `TutisellaTheme`-Objekt oder einen Getter und übergib dasselbe Objekt an den Parameter `theme` aller deiner Seiten.

## Zusammenfassung

| Anforderung | Verwendung |
|---|---|
| Anwendungsfarben festlegen | `background`, `primary`, `surface`, `textColor` |
| Dunklen oder hellen Modus wählen | `colorScheme` und `Page.isDarkTheme` |
| Schriftart ändern | `fontFamily` und bei Bedarf `Page.imports` |
| Alle Überschriften oder Buttons gestalten | `Decoration`-Felder wie `h1`, `button`, `input` |
| Eigene Selektorregeln schreiben | `cssRules` |
| Integrierte Stile deaktivieren | `useDefaults: false` |
| Picker an das Theme anpassen | `pickerTheme`, `pickerTexts`, `pickerSettings` |
