# Alles in Tutisella!

Denken wir an die grundlegenden Elemente, aus denen eine Webanwendung besteht: Seiten, die Nutzer besuchen können, sowie Überschriften, Texte, Bilder, Buttons auf diesen Seiten und Layouts, die bestimmen, wie sie angeordnet werden.

Tutisella! strukturiert all diese Bausteine rund um zwei zentrale Klassen.

- **Page** repräsentiert eine Webseite.
- **Block** repräsentiert eine Komponente, die die Benutzeroberfläche der Seite bildet.

Viele Strukturen, denen du bei der Entwicklung mit Tutisella! begegnest, stehen direkt oder indirekt mit diesen beiden Klassen in Verbindung. Deshalb ist es wichtig, zunächst ihre Aufgaben und ihre Beziehung zueinander zu verstehen.

## 1. Was ist Page?

Eine Webseite besitzt neben den Inhalten, die wir auf dem Bildschirm sehen, auch eine Adresse, einen Titel, eine Beschreibung, ein Theme und verschiedene Verhaltensweisen.

In Tutisella! werden all diese Eigenschaften innerhalb der Klasse `Page` definiert.

```dart
Page(
  path: '/',
  seo: const Seo(
    title: 'Startseite',
    description: 'Die Startseite meiner Website.',
  ),
  builder: (data) {
    return [
      Block.h1('Hallo Welt!'),
      Block.p('Willkommen auf meiner Website.'),
    ];
  },
)
```

In diesem Beispiel gibt es drei voneinander verschiedene Verantwortlichkeiten.

| Eigenschaft | Verantwortlichkeit |
|---|---|
| `path` | Bestimmt, unter welcher Adresse die Seite angezeigt wird. |
| `seo` | Definiert Titel, Beschreibung und weitere Metadaten der Seite. |
| `builder` | Erstellt die Benutzeroberfläche der Seite. |

So legt beispielsweise das in `Seo` definierte `title` den Seitentitel fest, der im Browser-Tab angezeigt wird. `Block.h1()` hingegen erzeugt eine Überschrift, die dem Nutzer im Seiteninhalt angezeigt wird.

Obwohl beide Überschriften sind, übernehmen sie im HTML-Dokument unterschiedliche Aufgaben.

```html
<html>
  <head>
    <title>Startseite</title>
  </head>
  <body>
    <h1>Hallo Welt!</h1>
    <p>Willkommen auf meiner Website.</p>
  </body>
</html>
```

Das obige HTML ist die vereinfachte Entsprechung des Beispiels.

Alle Eigenschaften der Klasse `Page` kannst du in der [Datei page.dart im Tutisella!-Quellcode](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) einsehen.

## 2. Was ist Block?

`Block` ist die grundlegende UI-Einheit von Tutisella!. Er kann den Typ, den Inhalt, das Erscheinungsbild, die Attribute und die Interaktionen eines HTML-Elements definieren.

Nehmen wir zum Beispiel an, wir möchten einen Absatz erstellen.

```dart
Block(
  tag: 'p',
  text: 'Hallo Welt!',
)
```

Die grundlegende HTML-Entsprechung dieser Definition sieht folgendermaßen aus.

```html
<p>Hallo Welt!</p>
```

Dasselbe können wir auch mit den vorgefertigten Methoden von Tutisella! erreichen.

```dart
Block.p('Hallo Welt!')
```

Beide Verwendungen erzeugen ein `Block`-Objekt.

Einige der wichtigsten Eigenschaften der Klasse `Block` sind folgende.

| Eigenschaft | Beschreibung |
|---|---|
| `tag` | Der Typ des zu erstellenden HTML-Elements. |
| `id` | Die eindeutige Kennung der Komponente. |
| `text` | Der Textinhalt der Komponente. |
| `contents` | Weitere Komponenten, die sich innerhalb dieser Komponente befinden. |
| `decoration` | Die visuellen Eigenschaften der Komponente. |
| `attributes` | HTML-Attribute und Ereignisdefinitionen. |
| `className` | Die CSS-Klasse der Komponente. |
| `onClick` | Funktion, die bei einem Klick ausgeführt wird. |

Hier gibt es ein wichtiges Detail. Das Konzept `Block` in Tutisella! ist unabhängig von der CSS-Eigenschaft `display: block`. Auch ein `span`-, `button`-, `img`- oder `input`-Element wird in Tutisella! als Block repräsentiert.

Den zugehörigen Quellcode findest du in der Datei [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart).

## 3. Warum ist alles ein Block?

Eine Überschrift, ein Button und ein Bild haben sehr unterschiedliche Eigenschaften. Dennoch müssen sie gemeinsam in der Benutzeroberfläche auftreten und auf dieselbe Weise verwaltet werden können.

Schauen wir uns das folgende Beispiel an.

```dart
List<Block> contents = [
  Block.h1('Mein Profil'),
  Block.image('/assets/profile.png'),
  Block.p('JeaFriday'),
  Block.button(
    text: 'Profil bearbeiten',
    onClick: (details) {
      print('Bearbeitung gestartet.');
    },
  ),
];
```

In dieser Liste befinden sich vier verschiedene HTML-Elemente. Da aus Sicht von Dart jedoch jedes davon den Rückgabetyp `Block` hat, können wir alle gemeinsam in derselben Liste speichern.

Dank dieser gemeinsamen Struktur gilt:

- Verschiedene Komponenten können in derselben Datenstruktur gehalten werden.
- Komponenten können ineinander verschachtelt werden.
- Benutzeroberflächen lassen sich mit Dart-Funktionen wiederverwendbar gestalten.
- Alle Komponenten können einen gemeinsamen Prozess zur HTML-Erzeugung durchlaufen.
- Zustandsverwaltung lässt sich auf unterschiedliche Komponententypen anwenden.

Dieser Ansatz verringert die Notwendigkeit, dass das Framework für jeden Komponententyp ein völlig unabhängiges UI-Verwaltungssystem entwickeln muss.

### Wie funktionieren die vorgefertigten Komponenten?

Wenn du in Tutisella! Ausdrücke wie `Block.h1()`, `Block.image()` oder `Block.button()` verwendest, werden im Hintergrund Hilfsmethoden ausgeführt, die die jeweilige Komponente erstellen.

In der Klasse `Block` befinden sich zum Beispiel folgende Definitionen.

```dart
static const h1 = Text.h1;
static const p = Text.p;
static const row = Layout.row;
static const column = Layout.column;
static const button = Button.create;
static const image = Media.image;
```

Daher erzeugen die folgenden beiden Aufrufe dieselbe Komponente.

```dart
Block.h1('Hallo Welt!')
```

```dart
Text.h1('Hallo Welt!')
```

Tutisella! bietet über `Block` einen gemeinsamen Einstiegspunkt für Komponenten, die in verschiedene Kategorien unterteilt sind.

Wie diese Strukturen aufgebaut sind, kannst du in den entsprechenden Quelldateien nachsehen.

- [Text | Textkomponenten](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/text.dart)
- [Layout | Layoutkomponenten](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/layout.dart)
- [Button | Button-Komponenten](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/button.dart)
- [Media | Medienkomponenten](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/media.dart)
- [Input | Eingabekomponenten](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/input.dart)

## 4. Der Block-Baum

Die Elemente einer Webseite stehen meist in einer hierarchischen Beziehung zueinander. Eine Karte kann ein Bild, eine Überschrift und eine Beschreibung enthalten. Die Karte selbst kann wiederum in einem anderen Layout-Element liegen.

In Tutisella! wird diese Beziehung über die Eigenschaft `contents` hergestellt.

```dart
Block.column(
  contents: [
    Block.h1('Meine Bibliothek'),
    Block.row(
      contents: [
        Block.image(
          '/assets/book.png',
          width: 100,
        ),
        Block.column(
          contents: [
            Block.h2('Kürk Mantolu Madonna'),
            Block.p('Sabahattin Ali'),
          ],
        ),
      ],
    ),
  ],
)
```

Die von diesem Code erzeugte UI-Struktur können wir in Form eines Baums darstellen.

```text
Column
├── H1
└── Row
    ├── Image
    └── Column
        ├── H2
        └── P
```

In dieser Struktur bezeichnen wir Komponenten, die andere Komponenten enthalten, als übergeordnete Komponenten und die darin enthaltenen als untergeordnete Komponenten.

Die Eigenschaft `contents` eines Blocks hat wiederum den Typ `List<Block>`. Dadurch lässt sich die Benutzeroberfläche in jeder gewünschten Tiefe aufbauen.

Allerdings gelten weiterhin die HTML-Regeln. HTML-Elemente wie `img`, `input` und `br` können beispielsweise keine Kindelemente enthalten.

Dieser hierarchische Ansatz steht in direktem Zusammenhang mit dem [Document Object Model (DOM)](https://developer.mozilla.org/en-US/docs/Web/API/Document_Object_Model/Introduction), das Browser zur Darstellung von HTML-Dokumenten verwenden.

## 5. Eigene Komponenten erstellen

Vielleicht möchtest du dieselbe Benutzeroberfläche in verschiedenen Teilen einer Anwendung verwenden. Auf einer Buchhandels-Website gibt es zum Beispiel für jedes Buch ein ähnliches Kartendesign.

Um in Tutisella! eine eigene Komponente zu erstellen, reicht es aus, eine Dart-Funktion zu schreiben, die einen `Block` zurückgibt.

```dart
Block bookCard({
  required String title,
  required String author,
}) {
  return Block.column(
    gap: .px(8),
    decoration: Decoration(
      padding: .px(16),
      backgroundColor: Color(0x171717),
      borderRadius: .px(12),
    ),
    contents: [
      .h2(title),
      .p(author),
    ],
  );
}
```

Jetzt können wir diese Komponente beliebig oft mit unterschiedlichen Daten verwenden.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      .h1('Meine Bibliothek'),
      .column(
        gap: .px(12),
        contents: [
          bookCard(
            title: 'Kürk Mantolu Madonna',
            author: 'Sabahattin Ali',
          ),
          bookCard(
            title: 'Çalıkuşu',
            author: 'Reşat Nuri Güntekin',
          ),
          bookCard(
            title: 'Saatleri Ayarlama Enstitüsü',
            author: 'Ahmet Hamdi Tanpınar',
          ),
        ],
      ),
    ];
  },
)
```

Wenn wir das Aussehen der Karten ändern möchten, müssen wir nur die Funktion `bookCard()` bearbeiten.

### Mehrere Blöcke zurückgeben

In manchen Fällen möchtest du Komponenten gemeinsam verwenden, ohne sie in ein neues umschließendes Element zu packen.

Dafür kannst du eine Funktion erstellen, die `List<Block>` zurückgibt.

```dart
List<Block> pageHeader() {
  return [
    .h1('Meine Bibliothek'),
    .p('Wählen Sie das Buch aus, das Sie lesen möchten.'),
    .sizedBox(height: 20),
  ];
}
```

Die von dieser Funktion zurückgegebene Liste kannst du mit dem Spread-Operator von Dart in die bestehende Liste einfügen.

```dart
Page(
  path: '/books',
  builder: (data) {
    return [
      ...pageHeader(),
      bookCard(
        title: 'Çalıkuşu',
        author: 'Reşat Nuri Güntekin',
      ),
    ];
  },
)
```

Der Operator `...` fügt die Elemente der zurückgegebenen Liste einzeln an der jeweiligen Stelle ein. So wird kein zusätzlicher HTML-Container erzeugt.

Weitere Informationen dazu findest du in der Dokumentation zu [Dart-Collections und Spread-Operatoren](https://dart.dev/language/collections#spread-operators).

## 6. Wie werden Page und Block in HTML umgewandelt?

Wenn Tutisella! eine Seite erstellt, ermittelt es zunächst das entsprechende `Page`-Objekt. Anschließend führt es die Funktion `builder` der Seite aus und erhält eine `List<Block>`.

Jeder Block besitzt eine Methode `toHTML()`, die seine eigene HTML-Entsprechung erzeugen kann.

```dart
final block = Block.h1('Hallo Welt!');

print(block.toHTML());
```

Befinden sich innerhalb eines Blocks weitere `Block`-Objekte, werden auch deren `toHTML()`-Methoden aufgerufen. Dieser Vorgang setzt sich fort, bis die untersten Komponenten des Baums erreicht sind.

In der Informatik wird dieses Verfahren als [Rekursion (recursion)](https://developer.mozilla.org/en-US/docs/Glossary/Recursion) bezeichnet.

Wir können den Erstellungsprozess vereinfacht darstellen.

```text
Page
  │
  └── builder(data)
        │
        └── List<Block>
              │
              ├── Block.toHTML()
              ├── Block.toHTML()
              │     ├── Block.toHTML()
              │     └── Block.toHTML()
              └── Block.toHTML()
                        │
                        ▼
                  HTML-Dokument
```

Der Server kombiniert den erzeugten HTML-Inhalt mit den SEO-Informationen der Seite, ihrem Theme, externen Ressourcen und den benötigten JavaScript-Dateien und sendet alles an den Browser.

Auf der Client-Seite werden dieselben UI-Definitionen verwendet, um Event-Listener zu binden und Zustandsänderungen auf das DOM anzuwenden.

Den Quellcode dieses Ablaufs kannst du in den folgenden Dateien einsehen.

| Quelle | Aufgabe |
|---|---|
| [page.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/page.dart) | Seitendefinition und Inhaltserstellung |
| [block.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/core/block.dart) | Komponentendefinition und HTML-Umwandlung |
| [page_renderer.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/build/page_renderer.dart) | Erstellung des HTML-Dokuments |
| [reactive_web.dart](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/reactive_web.dart) | Client-Interaktionen und DOM-Aktualisierungen |

## 7. Wann sollte ich Page und wann Block verwenden?

Bei der Entwicklung einer Benutzeroberfläche solltest du entscheiden, ob die zu erstellende Struktur eine eigenständige Seite oder ein Teil einer bestehenden Seite ist.

| Zu erstellende Struktur | Zu verwendender Typ |
|---|---|
| Startseite | `Page` |
| Benutzerprofilseite | `Page` |
| Produktdetailseite | `Page` |
| Navigationsleiste | `Block` |
| Benutzerprofilkarte | `Block` |
| Produktkarte | `Block` |
| Anmeldeformular | `Block` |
| Mehrere unabhängige UI-Elemente | `List<Block>` |

In einer Shopping-Anwendung wird beispielsweise die Adresse `/products` durch eine Page repräsentiert. Jede auf dieser Seite angezeigte Produktkarte kann dagegen als Block erstellt werden. Die Adresse `/products/:id`, die der Nutzer beim Auswählen eines Produkts besucht, lässt sich wiederum als eigene Page definieren.

Diese Trennung ermöglicht es dir, die Routing-Struktur der Anwendung und die UI-Komponenten unabhängig voneinander zu entwickeln. Seiten bilden die adressierbaren Bereiche der Anwendung, während Block-Objekte die Inhalte dieser Bereiche darstellen.