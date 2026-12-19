# Block-Struktur und Blocks

Beim Erstellen einer Benutzeroberfläche in Tutisella! ist die Klasse `Block` die Klasse, die du am häufigsten verwenden wirst. Von einer Überschrift über eine komplexe Formularstruktur bis hin zu einem Bild oder einer animierten Komponente werden alle Oberflächenelemente über diese Klasse abgebildet.

Tutisella! bietet neben über 110 (oder mehr!) vorgefertigten Komponentenmethoden auch Markdown-Unterstützung sowie eine allgemeine Block-Struktur, mit der du eigene HTML-Elemente erstellen kannst.

In diesem Abschnitt schauen wir uns die vorgefertigten Komponenten an, wie sie verwendet werden und welche Schritte im Hintergrund ablaufen.

## 1. Aufbau der Klasse Block

Der grundlegendste Weg, ein Block-Objekt zu erstellen, ist die direkte Verwendung des Konstruktors der Klasse `Block`.

```dart
Block(
  tag: 'div',
  id: 'welcome',
  className: 'welcome-container',
  decoration: Decoration(
    padding: .px(16),
    backgroundColor: Color(0x171717),
    borderRadius: .px(12),
  ),
  contents: [
    .h1('Hallo Welt!'),
    .p('Willkommen in meiner Tutisella-Anwendung.'),
  ],
)
```

In diesem Beispiel haben wir ein HTML-`div`-Element erstellt, sein Erscheinungsbild festgelegt und zwei verschiedene Komponenten darin platziert.

### Parameter von Block

| Parameter | Typ | Beschreibung |
|---|---|---|
| `tag` | `String` | Legt das zu erstellende HTML-Tag fest. |
| `id` | `String` | Legt die Kennung der Komponente fest. |
| `text` | `String?` | Legt den Textinhalt der Komponente fest. |
| `contents` | `List<Block>?` | Enthält die Unterkomponenten. |
| `decoration` | `Decoration?` | Definiert die CSS-Eigenschaften. |
| `attributes` | `Attributes?` | Definiert HTML-Attribute und Ereignisse. |
| `className` | `String?` | Legt die CSS-Klassen fest. |
| `title` | `String?` | Stellt zusätzliche Informationen über die Komponente bereit. |
| `role` | `String?` | Legt die Barrierefreiheitsrolle der Komponente fest. |
| `tabindex` | `String?` | Steuert das Fokusverhalten über die Tastatur. |
| `lang` | `String?` | Gibt die Sprache des Inhalts an. |
| `dir` | `String?` | Legt die Schreibrichtung des Textes fest. |
| `dataName` | `String?` | Fügt dem HTML-Element das Attribut `data-name` hinzu. |
| `onClick` | `EventCallback?` | Verarbeitet das Klickereignis. |

Der einzige Pflichtparameter des allgemeinen Block-Konstruktors ist der Wert `tag`. Vorgefertigte Komponenten können je nach Einsatzzweck weitere Pflichtparameter haben.

[Quellcode ansehen | Klasse Block](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart)

## 2. Wie funktionieren vorgefertigte Blocks?

Tutisella! stellt verschiedene Hilfsmethoden bereit, damit du nicht jedes HTML-Element von Hand erstellen musst.

Nehmen wir zum Beispiel an, wir möchten eine Überschrift erstellen.

```dart
Block(
  tag: 'h1',
  text: 'Hallo Welt!',
)
```

Dieselbe Komponente können wir auch mit folgendem Ausdruck erstellen.

```dart
Block.h1('Hallo Welt!')
```

Wenn wir den Quellcode der Klasse `Block` betrachten, stoßen wir auf folgende Definitionen.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Hierbei wird die Fähigkeit von Dart genutzt, Funktionen als Werte zu verwenden. `Block.h1` verweist direkt auf die Funktion `Text.h1`.

Daher sind die folgenden drei Verwendungen gleichwertig.

```dart
Block first = Block.h1('Hallo!');
Block second = Text.h1('Hallo!');
Block third = .h1('Hallo!');
```

Die dritte Verwendung nutzt das **Dot-Shorthand**-Feature von Dart. Da der erwartete Datentyp bekannt ist, muss der Klassenname nicht erneut geschrieben werden.

### Die Funktion buildBlock

Viele vorgefertigte Komponenten wie Schaltflächen, Formularelemente, Medienkomponenten und Tabellen greifen im Hintergrund auf eine gemeinsame Hilfsfunktion namens `buildBlock()` zurück.

Zum Beispiel:

```dart
Block.button(
  text: 'Speichern',
  disabled: false,
  onClick: (details) {
    print('Schaltfläche Speichern wurde angeklickt.');
  },
)
```

Dieser Aufruf durchläuft die folgenden Schritte.

```text
Block.button()
      │
      ▼
Button.create()
      │
      ▼
buildBlock()
      │
      ├── Bereitet HTML-Attribute vor
      ├── Ordnet Ereignisfunktionen zu
      ├── Überträgt visuelle Eigenschaften
      └── Erstellt das Block-Objekt
```

Nicht jede Komponente muss diese Hilfsfunktion verwenden. Text- und Layoutkomponenten verfügen beispielsweise über eigene Erzeugungsmechanismen.

`buildBlock()` wird im internen Mechanismus des Frameworks verwendet. Bei der Anwendungsentwicklung reicht es aus, die allgemeine Klasse `Block` und die vorgefertigten Methoden zu verwenden.

- [Definitionen der Block-Methoden](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L351-L460)
- [Quellcode der Funktion buildBlock](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

## 3. Textkomponenten

Textkomponenten sind in der Klasse `Text` definiert.

Tutisella! ermöglicht es dir, Textelemente für verschiedene Zwecke zu erstellen und dabei die semantische Struktur von HTML beizubehalten.

| Block | Verwendungszweck |
|---|---|
| `.h1()` – `.h6()` | Überschriften verschiedener Ebenen |
| `.p()` | Absatz |
| `.span()` | Inline-Textgruppe |
| `.b()` | Visuell hervorgehobener Text |
| `.strong()` | Wichtiger Inhalt |
| `.i()` | Abweichende Ausdrucksweise oder Fachbegriff |
| `.em()` | Semantische Betonung |
| `.u()` | Textliche Markierung |
| `.s()` | Nicht mehr aktueller Inhalt |
| `.small()` | Zusätzliche Hinweise und Kleingedrucktes |
| `.mark()` | Markierter Text |
| `.del()` | Gelöschter Inhalt |
| `.ins()` | Nachträglich eingefügter Inhalt |
| `.sub()` | Tiefgestellt |
| `.sup()` | Hochgestellt |
| `.code()` | Quellcode |
| `.pre()` | Vorformatierter Text |
| `.blockquote()` | Zitat auf Blockebene |
| `.q()` | Inline-Zitat |
| `.cite()` | Titel eines Werkes oder einer Quelle |
| `.abbr()` | Abkürzung |
| `.kbd()` | Tastatureingabe |
| `.samp()` | Beispiel einer Programmausgabe |
| `.variable()` | Variable oder mathematischer Ausdruck |
| `.dfn()` | Definierter Begriff |
| `.time()` | Datum oder Uhrzeit |
| `.address()` | Kontaktinformationen |
| `.label()` | Beschriftung |
| `.a()` | HTML-Link-Element |
| `.br()` | Zeilenumbruch |
| `.wbr()` | Mögliche Umbruchstelle |
| `.rich()` | Zusammenführen mehrerer Textkomponenten |

Zum Beispiel:

```dart
Block.column(
  contents: [
    .h1('Tutisella!'),
    .h2('Installation'),
    .p('Führen Sie den folgenden Befehl im Terminal aus.'),
    .code('dart pub add tutisella'),
    .small('Dart SDK ist erforderlich.'),
  ],
)
```

### Formatierte Texte

Wenn du nur einem bestimmten Teil eines Textes ein anderes Aussehen oder eine besondere Bedeutung verleihen möchtest, kannst du `.rich()` verwenden.

```dart
Block.rich(
  contents: [
    .span('Dieser Vorgang kann '),
    .strong('nicht rückgängig gemacht werden'),
    .span('. Möchten Sie fortfahren?'),
  ],
)
```

### Syntaxhervorhebung

Mit der Eigenschaft `highlightLanguage` in `Decoration` kannst du Quellcode entsprechend seiner Syntax farblich hervorheben lassen.

```dart
Block.pre(
  '''
void main() {
  print("Hallo Welt!");
}
''',
  decoration: Decoration(
    highlightLanguage: 'dart',
    backgroundColor: Color(0x171717),
    padding: .px(16),
    borderRadius: .px(8),
  ),
)
```

Formate wie Dart, Java, Kotlin, JavaScript, TypeScript, Python, HTML, CSS, SQL, JSON, YAML, Bash, PowerShell, C, C++ und CSV werden unterstützt.

- [Quellcode von Text](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Mechanismus zur Syntaxhervorhebung](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/highlight_text.dart)

## 4. Layoutkomponenten

Layoutkomponenten bestimmen, wie andere Block-Objekte innerhalb der Seite positioniert werden.

Diese Komponenten sind in der Klasse `Layout` definiert und nutzen hauptsächlich CSS Flexbox und Grid.

| Block | Beschreibung |
|---|---|
| `.row()` | Ordnet Komponenten horizontal an. |
| `.column()` | Ordnet Komponenten vertikal an. |
| `.stack()` | Ermöglicht das Übereinanderlegen von Komponenten. |
| `.positioned()` | Legt die absolute Position einer Komponente fest. |
| `.wrap()` | Bricht Komponenten, die nicht in die Zeile passen, in die nächste Zeile um. |
| `.grid()` | Erstellt ein Raster mit der festgelegten Spaltenanzahl. |
| `.center()` | Zentriert eine Komponente horizontal und vertikal. |
| `.spacer()` | Erzeugt einen flexiblen Leerraum. |
| `.sizedBox()` | Erstellt einen Bereich mit festgelegten Abmessungen. |

### Row und Column

```dart
Block.column(
  gap: .px(16),
  contents: [
    .h1('Benutzerprofil'),
    .row(
      gap: .px(8),
      contents: [
        .image('/assets/profile.png', width: 48),
        .strong('JeaFriday'),
        .spacer(),
        .button(text: 'Bearbeiten'),
      ],
    ),
  ],
)
```

Die Parameter, die dir in `Row` und `Column` häufig begegnen werden, sind folgende.

| Parameter | Beschreibung |
|---|---|
| `mainAlignment` | Legt die Ausrichtung entlang der Hauptachse fest. |
| `crossAlignment` | Legt die Ausrichtung entlang der Querachse fest. |
| `gap` | Legt den Abstand zwischen den Komponenten fest. |
| `scrollable` | Aktiviert das Scrollen entlang der Hauptachse. |
| `isExpanded` | Sorgt dafür, dass die Komponente den verfügbaren Platz im flexiblen Layout ausfüllt. |

Für `Row` ist die Hauptachse horizontal, für `Column` vertikal. Dies beeinflusst direkt das Verhalten der Ausrichtungsparameter.

### Grid

```dart
Block.grid(
  columns: 3,
  gap: .px(12),
  contents: [
    .p('Erstes'),
    .p('Zweites'),
    .p('Drittes'),
    .p('Viertes'),
    .p('Fünftes'),
    .p('Sechstes'),
  ],
)
```

Dieses Beispiel erstellt ein dreispaltiges Layout.

```text
┌───────────┬───────────┬───────────┐
│ Erstes    │ Zweites   │ Drittes   │
├───────────┼───────────┼───────────┤
│ Viertes   │ Fünftes   │ Sechstes  │
└───────────┴───────────┴───────────┘
```

### Stack und Positioned

```dart
Block.stack(
  contents: [
    .image('/assets/product.png', width: 300),
    .positioned(
      top: 10,
      right: 10,
      content: .strong('Neu'),
    ),
  ],
)
```

`Stack` platziert die Unterkomponenten im selben CSS-Grid-Bereich. `Positioned` hingegen ändert die CSS-Positionierungseigenschaften der übergebenen Komponente.

Wenn diese beiden Komponenten zusammen verwendet werden, lassen sich Etiketten, Schaltflächen oder Beschreibungen über Bildern platzieren.

### Unterschied zwischen content und contents

In Tutisella! stehen diese beiden Parameter für unterschiedliche Datentypen.

```dart
Block.center(
  content: .p('Eine einzelne Komponente'),
)
```

```dart
Block.column(
  contents: [
    .p('Erste Komponente'),
    .p('Zweite Komponente'),
  ],
)
```

`content` akzeptiert einen einzelnen Block, während `contents` eine `List<Block>` akzeptiert.

[Quellcode ansehen | Layout](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)

## 5. Schaltflächen

Schaltflächenkomponenten sind in der Klasse `Button` definiert.

| Block | Beschreibung |
|---|---|
| `.button()` | Erstellt eine universelle, anpassbare Schaltfläche. |
| `.normal()` | Erstellt eine Standardschaltfläche. |
| `.submit()` | Löst das Absenden eines Formulars aus. |
| `.reset()` | Setzt Formularelemente auf ihre Anfangswerte zurück. |

```dart
Block.button(
  text: 'Speichern',
  onClick: (details) {
    showSuccessToast('Gespeichert.');
  },
)
```

Du kannst innerhalb einer Schaltfläche auch andere Komponenten verwenden.

```dart
Block.button(
  contents: [
    .row(
      gap: .px(8),
      contents: [
        .icon(Icons.user, size: 20),
        .span('Mein Profil'),
      ],
    ),
  ],
  onClick: (_) {
    Navigator.goPage('/profile');
  },
)
```

Der Standard-HTML-Typ der Methode `.button()` ist auf `button` festgelegt. Daher löst sie beim Platzieren innerhalb eines Formulars nicht automatisch ein Absenden des Formulars aus.

[Quellcode ansehen | Button](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)

## 6. Eingabekomponenten

Eingabekomponenten werden verwendet, um verschiedene Arten von Daten vom Benutzer entgegenzunehmen.

| Block | Verwendungszweck |
|---|---|
| `.input()` | Direktes Festlegen des HTML-Eingabetyps |
| `.inputText()` | Einzeiliger Text |
| `.password()` | Passworteingabe |
| `.email()` | E-Mail-Adresse |
| `.number()` | Numerischer Wert |
| `.checkbox()` | Ankreuzbare Auswahl |
| `.radio()` | Einzelauswahl aus einer Gruppe |
| `.range()` | Numerische Auswahl über einen Schieberegler |
| `.file()` | Dateiauswahl |
| `.date()` | Datumsauswahl |
| `.color()` | Farbauswahl |
| `.hidden()` | Unsichtbares Formularfeld |
| `.textarea()` | Mehrzeiliger Text |
| `.select()` | Auswahlliste |
| `.option()` | Option in einer Auswahlliste |
| `.optionGroup()` | Gruppierung von Optionen |

### Texteingabe

```dart
Block.inputText(
  id: 'username',
  name: 'username',
  placeholder: 'Ihr Benutzername',
  maxLength: 32,
  isRequired: true,
  onInput: (details) {
    print(details.value);
  },
)
```

Den vom Benutzer eingegebenen Wert kannst du später auch über die ID auslesen.

```dart
final username = State('username').getValue();
```

### Auswahlliste

```dart
Block.select(
  id: 'language',
  contents: [
    .option('Türkçe', value: 'tr'),
    .option('English', value: 'en'),
    .option('Deutsch', value: 'de'),
  ],
  onChange: (details) {
    print(details.value);
  },
)
```

### Kontrollkästchen

```dart
Block.checkbox(
  id: 'agreement',
  checked: false,
  onChange: (details) {
    print(details.checked);
  },
)
```

Die Werte von Textfeldern lassen sich über `details.value` auslesen, die Zustände ankreuzbarer Elemente über `details.checked`.

Die browserseitigen Validierungen von Eingabekomponenten verbessern das Nutzungserlebnis. Daten, die an den Server gesendet werden, müssen zusätzlich serverseitig validiert werden.

[Quellcode ansehen | Input](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 7. Formularkomponenten

Formulare werden verwendet, um zusammengehörige Benutzereingaben zu einer logischen Einheit zusammenzufassen.

| Block | HTML-Entsprechung | Beschreibung |
|---|---|---|
| `.form()` | `form` | Erstellt ein Formular. |
| `.fieldset()` | `fieldset` | Gruppiert zusammengehörige Felder. |
| `.legend()` | `legend` | Fügt einer Feldgruppe eine Überschrift hinzu. |
| `.formLabel()` | `label` | Verknüpft eine beschreibende Beschriftung mit einem Eingabeelement. |
| `.output()` | `output` | Zeigt das Ergebnis eines Vorgangs an. |

Erstellen wir ein einfaches Buchsuchformular.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final name = State('book-name').getValue();

    if (name == null || name.trim().isEmpty) {
      showWarningToast('Bitte geben Sie einen Buchtitel ein.');
      return;
    }

    State('result').setText('Gesuchtes Buch: $name');
  },
  contents: [
    .column(
      gap: .px(12),
      contents: [
        .formLabel(
          'Buchtitel',
          forId: 'book-name',
        ),
        .inputText(
          id: 'book-name',
          isRequired: true,
        ),
        .submit('Suchen'),
        .p('', id: 'result'),
      ],
    ),
  ],
)
```

`details.preventDefault()` verhindert das standardmäßige Absendeverhalten des Browsers. Dadurch können wir die Formulardaten über Dart verarbeiten.

Der Parameter `forId` in `formLabel` stellt eine semantische Verbindung zwischen der Beschriftung und dem entsprechenden Eingabefeld her. Diese Verbindung ist für Besucher wichtig, die Tastatur und Bildschirmleser verwenden.

[Quellcode ansehen | Form](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/form.dart)

## 8. Medienkomponenten

Tutisella! verwaltet Bilder, Audiodateien, Videos und Vektorgrafiken über die Klasse `Media`.

| Block | Verwendungszweck |
|---|---|
| `.icon()` | Vorgefertigtes Vektor-Icon |
| `.image()` | Bild |
| `.video()` | Videoplayer |
| `.audio()` | Audioplayer |
| `.source()` | Alternative Medienquelle |
| `.track()` | Untertitel und Textspur |
| `.picture()` | Bildquellen passend zu unterschiedlichen Bedingungen |
| `.iframe()` | Externes HTML-Dokument |
| `.canvas()` | Programmatische Zeichenfläche |
| `.svg()` | Vektorgrafik |
| `.svgPath()` | SVG-Zeichenpfad |

### Verwendung von Bildern

```dart
Block.image(
  Assets.get('images/book.png'),
  alt: 'Vorderseite des Buches',
  width: 240,
  lazy: true,
  decoration: Decoration(
    borderRadius: .px(12),
  ),
)
```

Der Parameter `alt` liefert die textliche Entsprechung des Bildes. Die Eigenschaft `lazy` ermöglicht es dem Browser, das Laden des Bildes bei Bedarf zu verzögern.

### Verwendung von Icons

```dart
Block.icon(
  Icons.user,
  size: 32,
  color: Colors.turquoise,
  label: 'Benutzerprofil',
)
```

Die vorgefertigten Icons von Tutisella! werden als SVG-Komponenten erzeugt. Über `IconWeight` kannst du die unterstützten verschiedenen Strichstärken der Icons auswählen.

### Verwendung von Videos

```dart
Block.video(
  controls: true,
  contents: [
    .source(
      Assets.get('videos/example.mp4'),
      type: 'video/mp4',
    ),
    .track(
      Assets.get('videos/subtitles.vtt'),
      lang: 'tr',
      label: 'Türkisch',
    ),
  ],
)
```

- [Quellcode von Media](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Icon-System](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icon.dart)
- [Liste der vorgefertigten Icons](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/icons/icons.dart)

## 9. Listenkomponenten

In HTML gibt es verschiedene Elemente zum Erstellen geordneter, ungeordneter und beschreibender Listen. Tutisella! stellt diese Elemente über die Klasse `ListView` bereit.

| Block | HTML-Entsprechung |
|---|---|
| `.ordered()` | `ol` |
| `.unordered()` | `ul` |
| `.item()` | `li` |
| `.description()` | `dl` |
| `.term()` | `dt` |
| `.definition()` | `dd` |

### Geordnete Liste

```dart
Block.ordered(
  contents: [
    .item(text: 'Dart SDK installieren.'),
    .item(text: 'Ein neues Projekt erstellen.'),
    .item(text: 'Das Paket Tutisella hinzufügen.'),
  ],
)
```

### Dynamische Liste

Mithilfe der Collection-Funktionen von Dart kannst du eine Datenliste direkt in eine Benutzeroberfläche umwandeln.

```dart
final languages = [
  'Dart',
  'Java',
  'Kotlin',
  'Python',
];

final list = Block.unordered(
  contents: [
    for (final language in languages)
      .item(text: language),
  ],
);
```

### Beschreibungsliste

```dart
Block.description(
  contents: [
    .term('Page'),
    .definition('Repräsentiert eine Webseite.'),
    .term('Block'),
    .definition('Repräsentiert eine Oberflächenkomponente.'),
  ],
)
```

[Quellcode ansehen | ListView](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/list_view.dart)

## 10. Tabellenkomponenten

Tabellen werden zur Darstellung von Daten mit Zeilen- und Spaltenbeziehung verwendet.

| Block | HTML-Entsprechung | Aufgabe |
|---|---|---|
| `.table()` | `table` | Erstellt eine Tabelle. |
| `.tableHead()` | `thead` | Erstellt den Kopfbereich. |
| `.tableBody()` | `tbody` | Erstellt den Datenbereich. |
| `.tableFoot()` | `tfoot` | Erstellt den Fußbereich. |
| `.tableRow()` | `tr` | Erstellt eine Zeile. |
| `.tableCell()` | `td` | Erstellt eine Datenzelle. |
| `.tableHeader()` | `th` | Erstellt eine Kopfzelle. |

```dart
Block.table(
  caption: 'Bücherliste',
  headers: [
    .tableRow(
      contents: [
        .tableHeader(text: 'Buch', scope: 'col'),
        .tableHeader(text: 'Autor', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      contents: [
        .tableCell(text: 'Çalıkuşu'),
        .tableCell(text: 'Reşat Nuri Güntekin'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'İnce Memed'),
        .tableCell(text: 'Yaşar Kemal'),
      ],
    ),
  ],
)
```

Die erstellte Tabelle zeigt die folgenden Daten an.

| Buch | Autor |
|---|---|
| Çalıkuşu | Reşat Nuri Güntekin |
| İnce Memed | Yaşar Kemal |

Die Methode `Block.table()` nutzt die Parameter `headers`, `rows` und `footer`, um die entsprechenden HTML-Bereiche automatisch zu erzeugen.

Zum Verbinden von Zellen kannst du die Eigenschaften `colSpan` und `rowSpan` nutzen.

[Quellcode ansehen | Table](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/table.dart)

## 11. Navigationskomponenten

Navigationskomponenten werden verwendet, damit Benutzer verschiedene Seiten erreichen und Dateien herunterladen können.

| Block | Beschreibung |
|---|---|
| `.link()` | Erstellt einen Link. |
| `.nav()` | Gruppiert Navigationslinks. |
| `.download()` | Erstellt einen Download-Link für Dateien. |

```dart
Block.nav(
  label: 'Hauptmenü',
  contents: [
    .row(
      gap: .px(16),
      contents: [
        .link('/', text: 'Startseite'),
        .link('/books', text: 'Bücher'),
        .link('/about', text: 'Über uns'),
      ],
    ),
  ],
)
```

`Block.link()` erstellt ein echtes HTML-`a`-Element. Geeignete Links können vom clientseitigen Navigationssystem von Tutisella! verwaltet werden.

Wenn du das standardmäßige Weiterleitungsverhalten des Browsers nutzen möchtest, kannst du den Parameter `native` aktivieren.

```dart
Block.link(
  'https://dart.dev',
  text: 'Dart-Dokumentation',
  target: '_blank',
  native: true,
)
```

Um einen Datei-Download-Link zu erstellen:

```dart
Block.download(
  Assets.get('documents/guide.pdf'),
  text: 'Handbuch herunterladen',
  fileName: 'guide.pdf',
)
```

[Quellcode ansehen | Navigation](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/navigation.dart)

## 12. Markdown-Komponente

Tutisella! kann Texte im Markdown-Format direkt in einen Block-Baum umwandeln.

```dart
Block.markdown('''
# Tutisella!

Dies ist ein **Markdown**-Beispiel.

- Erster Punkt
- Zweiter Punkt
- Dritter Punkt
''')
```

Bei der Verarbeitung von Markdown-Inhalten werden folgende Schritte ausgeführt.

1. Der Text wird vom Markdown-Parser eingelesen.
2. Überschriften, Absätze, Listen und weitere Inhalte werden geparst.
3. Unterstützte Elemente werden in Block-Objekte umgewandelt.
4. Link- und Bildadressen werden überprüft.
5. Auf Codeblöcke mit Sprachangabe wird Syntaxhervorhebung angewendet.

Die Markdown-Unterstützung nutzt die Erweiterungen von GitHub Flavored Markdown. Tutisella! beschränkt die geparsten Elemente auf die von ihm unterstützten Tags.

Du kannst eine Markdown-Datei auch mit `Assets.readFile()` einlesen.

```dart
final content = await Assets.readFile(
  'docs/introduction.md',
);
```

Anschließend kannst du den erhaltenen Text an die Benutzeroberfläche übergeben.

```dart
Block.markdown(content)
```

Da das Einlesen der Datei asynchron erfolgt, solltest du diesen Vorgang nicht direkt innerhalb der synchron arbeitenden Methode `Page.builder` ausführen.

[Quellcode ansehen | Markdown-Mechanismus](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L221-L327)

## 13. Animierte Komponenten

Tutisella! bietet animierte Block-Methoden, um bei Zustandsänderungen Übergänge zwischen den visuellen Eigenschaften von Komponenten zu erzeugen.

| Block | Gesteuerte Eigenschaft |
|---|---|
| `.animatedOpacity()` | Deckkraft |
| `.animatedScale()` | Skalierung |
| `.animatedRotation()` | Drehung |
| `.animatedSlide()` | Horizontale und vertikale Bewegung |
| `.animatedPadding()` | Innenabstand |
| `.animatedContainer()` | Mehrere visuelle Eigenschaften |
| `.animatedPositioned()` | Position und Größe |
| `.animatedAlign()` | Ausrichtung |
| `.animatedSwitcher()` | Inhaltswechsel |
| `.animatedSize()` | Inhaltsabhängige Größenänderung |
| `.animatedCrossFade()` | Deckkraftübergang zwischen zwei Komponenten |

Erstellen wir eine einfache Deckkraft-Animation.

```dart
bool visible = true;

Block animationExample() {
  return .column(
    gap: .px(12),
    contents: [
      .animatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        content: .h2('Hallo Welt!'),
      ),
      .button(
        text: 'Sichtbarkeit umschalten',
        onClick: (_) {
          visible = !visible;
          setState();
        },
      ),
    ],
  );
}
```

Wenn die Variable `visible` aktualisiert wird, wertet `setState()` die Benutzeroberfläche neu aus. Die Komponente, deren Deckkraftwert sich ändert, spielt die Animation gemäß den definierten Übergangseigenschaften ab.

Dauer und Übergangsverhalten der Animationen lassen sich über die Klasse `Motion` konfigurieren.

- [Quellcode von AnimatedBlocks](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/animated_blocks.dart)
- [Quellcode von Motion](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/motion.dart)

## 14. Spieloberfläche

Tutisella! bietet eine spezielle Spieloberfläche zum Erstellen zweidimensionaler Spiele und Echtzeitzeichnungen.

```dart
Block.gameSurface(
  id: 'game',
  width: 800,
  height: 600,
)
```

Diese Komponente erstellt ein HTML-Canvas-Element mit speziellen Attributen, die die Spiel-Engine erkennen kann.

Die Spielschleife wird mit der Funktion `startGame()` gestartet.

```dart
startGame(
  'game',
  update: (game, delta) {
    // Spielzustand aktualisieren.
  },
  draw: (game) {
    game.canvas.clear('#171717');

    game.canvas.circle(
      400,
      300,
      40,
      color: '#40E0D0',
    );
  },
);
```

Die Funktion `update` steuert die Spiellogik, die Funktion `draw` die Zeichenvorgänge. Du kannst diese Funktion aufrufen, nachdem die Spieloberfläche erstellt wurde, zum Beispiel innerhalb von `pageStarted`.

[Quellcode ansehen | GameSurface](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/animation/game_surface.dart)

## 15. Wie wird ein Block zu HTML?

Im Zentrum des Mechanismus zur Oberflächengenerierung von Tutisella! steht die Methode `toHTML()`.

```dart
final block = Block.p(
  'Dart & HTML',
  id: 'example',
);

print(block.toHTML());
```

Die erzeugte Ausgabe sieht wie folgt aus.

```html
<p id="example" data-tutisella-id="0">Dart &amp; HTML</p>
```

Hierbei gibt es einige wichtige Vorgänge zu beachten.

### ID-Generierung

Wenn einer Komponente keine ID zugewiesen wurde, erzeugt Tutisella! mithilfe der Position der Komponente im Baum automatisch eine Kennung.

```dart
Block.column(
  contents: [
    .h1('Überschrift'),
    .p('Beschreibung'),
    .button(text: 'Speichern'),
  ],
)
```

Nehmen wir an, diese Struktur ist die erste Komponente auf oberster Ebene, dann werden die automatischen Kennungen wie folgt erzeugt.

```text
tutisella-auto-0
├── tutisella-auto-0-0
├── tutisella-auto-0-1
└── tutisella-auto-0-2
```

Das Attribut `data-tutisella-id` gibt die Position der Komponente im Baum an. Das Framework nutzt diese Information, um Ereignis-Listener den entsprechenden HTML-Elementen zuzuordnen.

Automatische Kennungen können sich ändern, wenn sich die Reihenfolge der Komponenten ändert. Komponenten, die du mit `State` verwaltest, solltest du selbst eine eindeutige und feste ID geben.

### Verarbeitung von Texten

Wenn Zeichen mit besonderer Bedeutung in HTML im Textinhalt verwendet werden, werden sie in die entsprechenden HTML-Zeichenentitäten umgewandelt.

Zum Beispiel:

```dart
Block.p('<strong>Hallo</strong>')
```

Diese Verwendung zeigt dem Benutzer die HTML-Tags als Text an. Um fetten Text zu erstellen, solltest du die entsprechende Komponente verwenden.

```dart
Block.strong('Hallo')
```

Tutisella! fügt außerdem bei Texten mit Zeilenumbrüchen, Tabulatoren oder aufeinanderfolgenden Leerzeichen bei Bedarf automatisch den Stil `white-space: pre-wrap` hinzu.

### Erzeugung von Unterkomponenten

Befinden sich innerhalb eines Blocks weitere Block-Objekte, wird für jedes einzelne die Methode `toHTML()` aufgerufen.

Im Quellcode wird dieser Vorgang wie folgt ausgeführt.

```dart
String content = "";

for (int i = 0; i < (contents?.length ?? 0); i++) {
  content += contents![i].toHTML(path: "$path-$i");
}
```

Dieser Vorgang wird fortgesetzt, bis alle Unterkomponenten erzeugt wurden.

Wird HTML-Elementen wie `img`, `input`, `br` und `source`, die keinen Inhalt akzeptieren, Text oder eine Unterkomponente übergeben, gibt das Framework eine Warnung aus und überspringt den betreffenden Inhalt.

[Quellcode ansehen | Block.toHTML()](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/core/block.dart#L66-L185)

## 16. Block-Objekte kopieren und umwandeln

Die Klasse Block bietet verschiedene Methoden, um aus bestehenden Komponenten neue Komponenten zu erstellen und die Daten von Komponenten in verschiedenen Formaten darzustellen.

### copyWith()

Erstellt einen neuen Block, indem bestimmte Eigenschaften eines bestehenden Block-Objekts geändert werden.

```dart
final original = Block.p(
  'Erster Text',
  decoration: Decoration(
    color: Colors.white,
    fontSize: .px(16),
  ),
);

final modified = original.copyWith(
  text: 'Zweiter Text',
);
```

Der Text des Objekts `original` bleibt unverändert. Das Objekt `modified` hingegen behält dieselben Darstellungseigenschaften bei und verwendet den neuen Text.

### toMap()

Wandelt die unterstützten Eigenschaften des Block-Objekts in eine Struktur vom Typ `Map<String, dynamic>` um.

```dart
final block = Block.h1(
  'Hallo',
  id: 'title',
);

final map = block.toMap();
```

Die erhaltenen Daten:

```json
{
  "tag": "h1",
  "id": "title",
  "text": "Hallo"
}
```

### toJson()

Wandelt die von `toMap()` erzeugten Daten in einen String im JSON-Format um.

```dart
final json = block.toJson();
```

Ausführbarer Dart-Code wie Ereignisfunktionen wird in diese Umwandlung nicht einbezogen. Daher speichert die JSON-Ausgabe nicht das gesamte Laufzeitverhalten einer Komponente.

## 17. Zusammenhang zwischen Blocks und Zustandsverwaltung

Wenn du einen Block erstellst, definierst du, wie die Benutzeroberfläche aussehen soll. Die im Browser angezeigte Komponente ist das auf Grundlage dieser Definition erzeugte DOM-Element.

Tutisella! hält die Beziehung zwischen diesen beiden Strukturen durch reaktive Zustandsverwaltung aufrecht.

Erstellen wir zum Beispiel eine wiederverwendbare Buchkarte.

```dart
Block bookCard(
  String id,
  String title,
  String author,
) {
  return Block(
    tag: 'article',
    id: 'book-$id',
    decoration: Decoration(
      padding: .px(16),
    ),
    contents: [
      .h2(title),
      .p(
        'Autor noch nicht angezeigt.',
        id: 'author-$id',
      ),
      .button(
        text: 'Autor anzeigen',
        onClick: (_) {
          State('author-$id').setText(author);
        },
      ),
    ],
  );
}
```

Verwenden wir diese Komponente innerhalb einer Seite.

```dart
Page(
  path: '/',
  builder: (_) => [
    .h1('Meine Bibliothek'),

    bookCard(
      '42',
      'Çalıkuşu',
      'Reşat Nuri Güntekin',
    ),

    bookCard(
      '57',
      'İnce Memed',
      'Yaşar Kemal',
    ),
  ],
)
```

Obwohl jede Buchkarte von derselben Funktion erstellt wird, besitzt jede eine andere Kennung. Wenn der Benutzer auf die Schaltfläche der ersten Karte klickt, wird nur der Text der Komponente mit der Kennung `author-42` aktualisiert.

Der allgemeine Arbeitsablauf sieht wie folgt aus.

```text
Block-Definitionen
       │
       ▼
HTML-Generierung
       │
       ▼
DOM-Baum des Browsers
       │
       ▼
Verknüpfung der Ereignis-Listener
       │
       ▼
Benutzerinteraktion
       │
       ├── setState()
       │     └── Seitenbaum neu auswerten
       │
       └── State(id)
             └── Entsprechende Komponente aktualisieren
                      │
                      ▼
                DOM-Aktualisierung
```

Wenn `setState()` aufgerufen wird, wird der Block-Baum der Seite neu ausgewertet und mit dem aktuellen DOM verglichen. Bei Änderungen über `State(id)` hingegen wird direkt auf der betreffenden Komponente und bei Bedarf auf ihren Unterkomponenten gearbeitet.

Dieser Unterschied ist besonders wichtig, wenn du auf Seiten mit vielen Komponenten entscheidest, welche Methode zur Zustandsverwaltung du einsetzt.

Den Quellcode der zugehörigen Mechanismen kannst du in den folgenden Dateien einsehen.

- [Reaktives Oberflächen- und DOM-Aktualisierungssystem](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart)
- [Zustandsoperationen auf Block-Ebene](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)
- [Zustandsverwaltung von Eingabefeldern](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/input_state.dart)