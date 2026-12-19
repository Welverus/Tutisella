# Attributes und Ereignisse

Das Erscheinungsbild von Komponenten auf einer Webseite können wir mit der Klasse `Decoration` steuern. Wir müssen jedoch auch festlegen, wie eine Komponente mit dem Benutzer interagiert, welche HTML-Attribute sie besitzt und welche Aktionen sie in bestimmten Situationen ausführt.

Beispielsweise möchten wir beim Klicken auf einen Button eine Aktion ausführen, den in ein Textfeld eingegebenen Wert auslesen oder erkennen, wenn der Mauszeiger über eine Komponente bewegt wird.

In Tutisella! können wir diese Vorgänge über die Klasse `Attributes` und Ereignisfunktionen umsetzen.

## 1. Was ist Attributes?

Eigenschaften, die einem Element in HTML zusätzliche Informationen und Verhaltensweisen verleihen, nennt man **Attribute**.

Schauen wir uns den folgenden HTML-Code an.

```html
<input
  type="text"
  placeholder="Buchtitel"
  required
  maxlength="100"
>
```

In diesem Beispiel wurden für das `input`-Element vier verschiedene Attribute definiert.

| Attribut | Aufgabe |
|---|---|
| `type` | Legt den Typ des Eingabefelds fest. |
| `placeholder` | Legt den Hinweistext fest, der angezeigt wird, wenn das Feld leer ist. |
| `required` | Macht das Ausfüllen des Felds erforderlich. |
| `maxlength` | Begrenzt die maximal eingebbare Zeichenanzahl. |

In Tutisella! können wir dieselbe Struktur wie folgt erstellen.

```dart
Block.inputText(
  attributes: Attributes(
    placeholder: HtmlPlaceholder('Buchtitel'),
    required: HtmlRequired.yes,
    maxLength: HtmlMaxLength(100),
  ),
)
```

Tutisella! bildet HTML-Attribute über Dart-Klassen ab. Dadurch kannst du die Autovervollständigung und Typprüfung deiner Entwicklungsumgebung nutzen.

> Im Quellcode von Tutisella! ist für die Klasse `Attributes` außerdem ein Typalias namens `Attributes` definiert. Du kannst beide Klassennamen verwenden. Der Name des Parameters auf Block lautet jedoch `attributes`.

```dart
typedef Attributes = Attributes;
```

[Quellcode ansehen | Klasse Attributes](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/attributes.dart)

## 2. Attribute definieren

In Tutisella! gibt es für viele HTML-Attribute eine eigene Dart-Klasse.

| HTML-Attribut | Tutisella!-Entsprechung |
|---|---|
| `title` | `HtmlTitle` |
| `placeholder` | `HtmlPlaceholder` |
| `disabled` | `HtmlDisabled` |
| `required` | `HtmlRequired` |
| `maxlength` | `HtmlMaxLength` |
| `readonly` | `HtmlReadOnly` |
| `checked` | `HtmlChecked` |
| `alt` | `HtmlAlt` |
| `aria-label` | `HtmlAriaLabel` |
| `aria-pressed` | `HtmlAriaPressed` |

Fügen wir zum Beispiel einem Button eine Beschreibung hinzu und deaktivieren ihn.

```dart
Block.button(
  text: 'Speichern',
  attributes: Attributes(
    title: HtmlTitle('Änderungen speichern'),
    disabled: HtmlDisabled.yes,
    ariaLabel: HtmlAriaLabel('Speichern'),
  ),
)
```

Einige Attribute bieten vordefinierte Werte.

```dart
HtmlDisabled.yes
HtmlDisabled.no

HtmlRequired.yes
HtmlRequired.no
```

Mit der kontextbezogenen Kurzschreibweise von Dart kannst du diese Ausdrücke vereinfachen.

```dart
Block.button(
  text: 'Speichern',
  attributes: Attributes(
    disabled: .yes,
    required: .no,
  ),
)
```

Du solltest darauf achten, ob ein Attribut vom jeweiligen HTML-Element unterstützt wird. Das Attribut `required` ist beispielsweise bei einem Texteingabefeld sinnvoll, bei einem normalen Button jedoch wirkungslos.

### Vorgefertigte Block-Parameter

Einige vorgefertigte Block-Methoden stellen häufig verwendete HTML-Attribute direkt als Parameter bereit.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Benutzername',
  maxLength: 30,
  isRequired: true,
)
```

Im Hintergrund dieser Verwendung werden ebenfalls die entsprechenden Attribute erstellt und an das Block-Objekt übergeben.

[Quellcode ansehen | Block-Erstellungsmechanismus](https://github.com/Welverus/Tutisella/blob/main/lib/src/blocks/block_builder.dart)

[Alle HTML-Attribute ansehen](https://github.com/Welverus/Tutisella/tree/main/lib/src/attributes)

## 3. Eigene Attribute mit Raw definieren

Für HTML-Attribute, für die es keine vorgefertigte Klasse gibt oder die du direkt definieren möchtest, kannst du den Parameter `raw` verwenden.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    raw: {
      'data-book-id': '42',
      'data-category': 'roman',
      'data-price': 150,
    },
  ),
)
```

Im erzeugten HTML-Dokument besitzt das jeweilige Element im Wesentlichen die folgenden Attribute.

```html
<article
  data-book-id="42"
  data-category="roman"
  data-price="150"
>
  Çalıkuşu
</article>
```

Der Parameter `raw` akzeptiert einen Wert vom Typ `Map<String, Object?>`.

Die unterstützten Grunddatentypen sind folgende.

- `String`
- `num`
- `bool`
- `null`

Wenn dasselbe Attribut sowohl über einen typisierten Parameter als auch innerhalb von `raw` definiert wird, hat beim Erzeugen von `Attributes.toMap()` der Wert in `raw` Vorrang.

### DataAttributes

Die `data-*`-Attribute von HTML ermöglichen es uns, einem Element anwendungsspezifische Zusatzinformationen anzuhängen.

Tutisella! bietet zu diesem Zweck einen speziellen Parameter `dataAttributes`.

```dart
Block(
  tag: 'article',
  text: 'Çalıkuşu',
  attributes: Attributes(
    dataAttributes: {
      'book-id': HtmlDataValue.text('42'),
      'price': HtmlDataValue.number(150),
      'available': HtmlDataValue.boolean(true),
    },
  ),
)
```

Durch diese Definition werden die folgenden HTML-Attribute erzeugt.

```html
data-book-id="42"
data-price="150"
data-available="true"
```

Denke daran, dass `data-*`-Attribute vom Benutzer eingesehen werden können. Du solltest in diesen Feldern keine Passwörter, API-Schlüssel oder andere sensible Informationen speichern.

[MDN | HTML-Eigenschaft dataset](https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/dataset)

## 4. Attribute untersuchen und testen

Die Klasse `Attributes` bietet Methoden, mit denen du die erstellten Attribute in verschiedenen Datenformaten untersuchen kannst.

```dart
final attributes = Attributes(
  placeholder: HtmlPlaceholder('Buchtitel'),
  required: HtmlRequired.yes,
  raw: {
    'data-source': 'catalog',
  },
);
```

### toMap()

Wandelt die Attribute in eine Dart-Collection um.

```dart
final values = attributes.toMap();

print(values['placeholder']);
print(values['required']);
print(values.containsKey('data-source'));
```

Ausgabe:

```text
Buchtitel
true
true
```

Mit dieser Methode kannst du prüfen, ob ein Attribut definiert ist und welchen Wert es hat.

### toHTML()

Wandelt die Attribute in einen Text um, der in HTML verwendet werden kann.

```dart
print(attributes.toHTML());
```

Ausgabe:

```html
placeholder="Buchtitel" required data-source="catalog"
```

### toJson()

Wandelt die Attribute in einen `String`-Wert im JSON-Format um.

```dart
print(attributes.toJson());
```

```json
{
  "placeholder": "Buchtitel",
  "required": true,
  "data-source": "catalog"
}
```

Ereignisfunktionen werden in diese Umwandlungen nicht einbezogen. Tutisella! verwaltet Ereignisse und HTML-Attribute in getrennten Strukturen.

### copyWith()

Du kannst ein neues Objekt erstellen, indem du bestimmte Eigenschaften eines bestehenden `Attributes`-Objekts änderst.

```dart
final updatedAttributes = attributes.copyWith(
  placeholder: HtmlPlaceholder('Autorname'),
  required: HtmlRequired.no,
);
```

Dieser Vorgang verändert das ursprüngliche `attributes`-Objekt nicht.

## 5. Was sind Ereignisse?

Bestimmte Vorgänge, die in Webanwendungen vom Benutzer oder vom Browser ausgelöst werden, nennt man **Events** bzw. **Ereignisse**.

Das Klicken auf einen Button, das Drücken einer Taste auf der Tastatur, das Scrollen der Seite oder das Absenden eines Formulars sind Beispiele dafür.

In Tutisella! können wir auf Ereignisse mit Dart-Funktionen reagieren.

Schauen wir uns das einfachste Beispiel anhand eines Buttons an.

```dart
Block.button(
  text: 'Klick mich',
  onClick: (details) {
    print('Button wurde geklickt.');
  },
)
```

Jedes Mal, wenn der Benutzer auf den Button klickt, wird die Funktion ausgeführt, die wir dem Parameter `onClick` übergeben haben.

Dasselbe Verhalten können wir auch über `Attributes` definieren.

```dart
Block.button(
  text: 'Klick mich',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Button wurde geklickt.');
    }),
  ),
)
```

Das Definieren von Ereignissen über `Attributes` ermöglicht es uns, auch bei Block-Methoden, die den entsprechenden Ereignisparameter nicht direkt bereitstellen, Interaktionen zu erzeugen.

Beispielsweise können wir erkennen, wenn auf einen Absatz geklickt wird.

```dart
Block.p(
  'Klicke auf diesen Text.',
  attributes: Attributes(
    onClick: HtmlOnClick((details) {
      print('Absatz wurde geklickt.');
    }),
  ),
)
```

Wenn du eine Komponente entwirfst, die eine Benutzeraktion ausführt, solltest du aus Gründen der Tastatur-Barrierefreiheit zweckmäßige HTML-Elemente wie `Block.button` bevorzugen.

## 6. Die Klasse EventDetails

In Tutisella! ist der Grundtyp von Ereignisfunktionen wie folgt definiert.

```dart
typedef EventCallback = void Function(EventDetails details);
```

Wenn ein Ereignis eintritt, übergibt Tutisella! der jeweiligen Funktion ein `EventDetails`-Objekt.

Dieses Objekt ermöglicht uns den Zugriff auf verschiedene Daten wie den Typ des Ereignisses, das Element, an dem es aufgetreten ist, Mauskoordinaten und Tastaturinformationen.

```dart
Block.button(
  id: 'save-button',
  text: 'Speichern',
  onClick: (details) {
    print(details.type);
    print(details.id);
    print(details.clientX);
    print(details.clientY);
  },
)
```

Eine mögliche Ausgabe sieht wie folgt aus.

```text
click
save-button
425
280
```

### Häufig verwendete EventDetails-Eigenschaften

| Eigenschaft | Beschreibung |
|---|---|
| `type` | Typ des eingetretenen Ereignisses. |
| `id` | ID des Elements, an das der Ereignis-Listener gebunden ist. |
| `target` | Ziel, an dem das Ereignis begonnen hat. |
| `currentTarget` | Ziel, an das der Ereignis-Listener gebunden ist. |
| `value` | Aktueller Wert des Ziel-Eingabefelds. |
| `checked` | Aktivierungszustand des Zielelements. |
| `key` | Wert der auf der Tastatur gedrückten Taste. |
| `code` | Code der physischen Taste auf der Tastatur. |
| `clientX` | Horizontale Koordinate bezogen auf den sichtbaren Bereich. |
| `clientY` | Vertikale Koordinate bezogen auf den sichtbaren Bereich. |
| `pageX` | Horizontale Koordinate bezogen auf das Dokument. |
| `pageY` | Vertikale Koordinate bezogen auf das Dokument. |
| `button` | Betreffende Maustaste. |
| `ctrlKey` | Zustand, ob die Strg-Taste gedrückt ist. |
| `shiftKey` | Zustand, ob die Umschalttaste gedrückt ist. |
| `altKey` | Zustand, ob die Alt-Taste gedrückt ist. |
| `timeStamp` | Zeitinformation, wann das Ereignis eingetreten ist. |

Nicht jedes Ereignis stellt alle Eigenschaften bereit. Bei einem Tastaturereignis sind beispielsweise unter Umständen keine Mauskoordinaten vorhanden. Deshalb sind viele Eigenschaften als nullable definiert.

[Quellcode ansehen | EventDetails und EventCallback](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/event_details.dart)

## 7. Unterschied zwischen Target und CurrentTarget

Bei verschachtelten Block-Strukturen ist es wichtig, die Begriffe `target` und `currentTarget` richtig zu verstehen.

Schauen wir uns das folgende Beispiel an.

```dart
Block.button(
  id: 'save-button',
  contents: [
    Block.span(
      'Speichern',
      id: 'save-text',
    ),
  ],
  onClick: (details) {
    print(details.target.id);
    print(details.currentTarget.id);
  },
)
```

In diesem Beispiel befindet sich innerhalb eines Buttons ein `span`-Element.

```text
button (save-button)
└── span (save-text)
```

Wenn der Benutzer direkt auf den Text klickt, wird folgende Ausgabe erzielt.

```text
save-text
save-button
```

Denn das Ereignis hat am `span`-Element begonnen und hat den Ereignis-Listener erreicht, der sich auf dem übergeordneten `button`-Element befindet.

| Eigenschaft | Wert |
|---|---|
| `details.target.id` | `save-text` |
| `details.currentTarget.id` | `save-button` |
| `details.id` | `save-button` |

Das Weiterleiten eines Ereignisses von dem Element, an dem es begonnen hat, zu dessen übergeordneten Elementen nennt man **Event-Bubbling**.

### Eigenschaften des Zielelements auslesen

`target` und `currentTarget` sind Objekte vom Typ `EventTargetDetails`.

```dart
onClick: (details) {
  print(details.currentTarget.tag);
  print(details.currentTarget.text);
  print(details.currentTarget.className);
  print(details.currentTarget.disabled);
  print(details.currentTarget.clientWidth);
  print(details.currentTarget.clientHeight);
},
```

Browser-Eigenschaften, für die es keine vorgefertigte Entsprechung gibt, kannst du auch mit der Methode `get<T>()` auslesen.

```dart
final title = details.currentTarget.get<String>('title');
```

Es ist ebenfalls möglich, auf eigene Datenattribute zuzugreifen.

```dart
final bookId = details.currentTarget.get<String>(
  'dataset.bookId',
);
```

Dieser Ausdruck liest den Wert des Attributs `data-book-id` in HTML aus.

[MDN | Event.currentTarget](https://developer.mozilla.org/en-US/docs/Web/API/Event/currentTarget)

## 8. Mausereignisse

Mausereignisse ermöglichen es uns, die Zeigerbewegungen des Benutzers und die mit den Maustasten ausgeführten Aktionen zu verfolgen.

| Ereignis | Eintrittssituation |
|---|---|
| `onClick` | Wenn auf das Element geklickt wird |
| `onMouseEnter` | Wenn der Mauszeiger in den Bereich des Elements eintritt |
| `onMouseLeave` | Wenn der Mauszeiger den Bereich des Elements verlässt |
| `onMouseMove` | Wenn der Mauszeiger über das Element bewegt wird |
| `onMouseDown` | Wenn eine Maustaste gedrückt wird |
| `onMouseUp` | Wenn eine Maustaste losgelassen wird |
| `onMouseOver` | Wenn der Mauszeiger über das Element oder dessen Unterelemente bewegt wird |
| `onMouseOut` | Wenn der Mauszeiger den Bereich des jeweiligen Ziels verlässt |
| `onWheel` | Wenn das Mausrad bewegt wird |

Erstellen wir nun ein Beispiel, das erkennt, wenn der Mauszeiger über einen Button bewegt wird.

```dart
Page(
  path: '/',
  builder: (data) => [
    Block.button(
      text: 'Buchdetails',
      attributes: Attributes(
        onMouseEnter: HtmlOnMouseEnter((details) {
          State('info').setText('Details des Buchs anzeigen.');
        }),
        onMouseLeave: HtmlOnMouseLeave((details) {
          State('info').setText('');
        }),
      ),
    ),
    Block.p(
      '',
      id: 'info',
    ),
  ],
)
```

Wenn der Mauszeiger über den Button bewegt wird, wird die Beschreibung angezeigt. Wenn er den Button verlässt, wird die Beschreibung wieder entfernt.

Hier haben wir mithilfe der Klasse `State` ausschließlich den Text der Komponente mit der ID `info` geändert.

### Unterschied zwischen MouseEnter und MouseOver

Das Ereignis `mouseenter` tritt ein, wenn die Grenzen eines Elements betreten werden, und breitet sich nicht zu übergeordneten Elementen aus.

Das Ereignis `mouseover` hingegen kann sich ausbreiten. Der Wechsel zwischen Unterelementen kann dazu führen, dass der Listener auf dem übergeordneten Element erneut ausgeführt wird.

Wenn du erkennen möchtest, dass der Mauszeiger über eine aus verschachtelten Komponenten bestehende Karte bewegt wird, ist die Verwendung von `onMouseEnter` und `onMouseLeave` in der Regel besser geeignet.

[MDN | Vergleich von MouseEnter und MouseOver](https://developer.mozilla.org/en-US/docs/Web/API/Element/mouseenter_event)

## 9. Tastaturereignisse

Mithilfe von Tastaturereignissen kannst du prüfen, welche Taste der Benutzer gedrückt hat und ob Modifikatortasten gedrückt sind.

```dart
Block.inputText(
  id: 'search',
  placeholder: 'Buch suchen',
  attributes: Attributes(
    onKeyDown: HtmlOnKeyDown((details) {
      if (details.key == 'Enter') {
        final query = details.value;

        print('Gesuchtes Buch: $query');
      }
    }),
  ),
)
```

Wenn der Benutzer im Textfeld die Enter-Taste drückt, können wir den Suchvorgang starten.

Wir können auch prüfen, ob mehrere Tasten gleichzeitig verwendet werden.

```dart
onKeyDown: HtmlOnKeyDown((details) {
  if (details.ctrlKey == true &&
      details.key?.toLowerCase() == 's') {
    details.preventDefault();

    print('Speichervorgang gestartet.');
  }
}),
```

Wenn der Benutzer in diesem Beispiel die Tastenkombination Strg + S drückt, wird das Standardverhalten des beim Listener ankommenden Ereignisses verhindert und unsere eigene Aktion ausgeführt.

| Eigenschaft | Aufgabe |
|---|---|
| `onKeyDown` | Wird ausgeführt, wenn eine Taste gedrückt wird. |
| `onKeyUp` | Wird ausgeführt, wenn eine Taste losgelassen wird. |
| `details.key` | Liefert den von der Taste erzeugten Wert. |
| `details.code` | Liefert den Code der physischen Taste. |
| `details.repeat` | Gibt an, dass sich das Ereignis durch Gedrückthalten der Taste wiederholt. |

## 10. Formular- und Eingabeereignisse

Zu den häufigsten Ereignissen, die uns in Anwendungen begegnen, in denen wir Daten vom Benutzer entgegennehmen, gehören `onInput`, `onChange` und `onSubmit`.

### OnInput

Wird ausgeführt, wenn der Wert des Eingabefelds vom Benutzer geändert wird.

```dart
Block.inputText(
  id: 'username',
  placeholder: 'Benutzername',
  onInput: (details) {
    print(details.value);
  },
)
```

Wenn der Benutzer nacheinander die Zeichen `D`, `a`, `r` und `t` eingibt, werden die folgenden Ausgaben erzielt.

```text
D
Da
Dar
Dart
```

Dieses Ereignis kann für Live-Suche, Zeichenzähler und sofortige Validierung verwendet werden.

### OnChange

Wird ausgeführt, wenn eine Änderung in einem Eingabefeld vom Browser abgeschlossen wird. Der Zeitpunkt des Ereigniseintritts hängt vom verwendeten HTML-Element ab.

```dart
Block.inputText(
  placeholder: 'E-Mail-Adresse',
  onChange: (details) {
    print('Neuer Wert: ${details.value}');
  },
)
```

Bei Textfeldern tritt es üblicherweise ein, wenn der Benutzer den Wert geändert hat und das Feld danach den Fokus verliert.

### OnSubmit

Wird ausgeführt, wenn ein Formular abgesendet wird.

```dart
Block.form(
  onSubmit: (details) {
    details.preventDefault();

    final username = State('username').getValue();

    print('Benutzername: $username');
  },
  contents: [
    Block.formLabel(
      'Benutzername',
      forId: 'username',
    ),
    Block.inputText(
      id: 'username',
      isRequired: true,
    ),
    Block.submit('Absenden'),
  ],
)
```

Mithilfe von `preventDefault()` haben wir das standardmäßige Formular-Absendeverhalten des Browsers verhindert. Dadurch können wir die Formulardaten in unserem Dart-Code verarbeiten.

## 11. Das Verhalten von Ereignissen steuern

Die Klasse `EventDetails` bietet drei wichtige Methoden, um das Standardverhalten und die Ausbreitung von Ereignissen zu steuern.

### preventDefault()

Verhindert das Standardverhalten eines abbrechbaren Ereignisses, das vom Browser ausgeführt würde.

```dart
details.preventDefault();
```

Es kann beispielsweise verwendet werden, um das standardmäßige HTTP-Absenden eines Formulars zu verhindern.

### stopPropagation()

Stoppt die Ausbreitung des Ereignisses auf andere Elemente.

```dart
Block(
  tag: 'div',
  onClick: (details) {
    print('Äußerer Bereich wurde geklickt.');
  },
  contents: [
    Block.button(
      text: 'Löschen',
      onClick: (details) {
        details.stopPropagation();

        print('Löschen-Button wurde geklickt.');
      },
    ),
  ],
)
```

Wenn der Benutzer auf den Löschen-Button klickt, wird nur die folgende Meldung angezeigt.

```text
Löschen-Button wurde geklickt.
```

Wäre `stopPropagation()` nicht verwendet worden, hätte das Klick-Ereignis auch den Listener auf dem übergeordneten Element erreicht.

### stopImmediatePropagation()

Stoppt die Ausbreitung des Ereignisses und verhindert, dass weitere noch nicht ausgeführte Ereignis-Listener auf demselben Ziel ausgeführt werden.

```dart
details.stopImmediatePropagation();
```

| Methode | Verhindert Standardverhalten | Stoppt Ausbreitung |
|---|---|---|
| `preventDefault()` | Ja, sofern das Ereignis abbrechbar ist | Nein |
| `stopPropagation()` | Nein | Ja |
| `stopImmediatePropagation()` | Nein | Ja |

Für detailliertere Informationen kannst du die entsprechenden Browser-Dokumentationen einsehen.

- [MDN | preventDefault](https://developer.mozilla.org/en-US/docs/Web/API/Event/preventDefault)
- [MDN | stopPropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopPropagation)
- [MDN | stopImmediatePropagation](https://developer.mozilla.org/en-US/docs/Web/API/Event/stopImmediatePropagation)

## 12. Attribute zur Laufzeit ändern

Nachdem ein Block erstellt wurde, kannst du die Klasse `State` nutzen, um seine Attribute auszulesen oder zu ändern.

Definieren wir zunächst einen Button.

```dart
Block.button(
  id: 'save-button',
  text: 'Speichern',
  disabled: true,
)
```

### Vorhandene Attribute auslesen

```dart
final attributes = State('save-button').getAttributes();

print(attributes);
```

Wir können prüfen, ob ein bestimmtes Attribut vorhanden ist.

```dart
final isDisabled = State('save-button')
    .getAttributes()
    .containsKey('disabled');

print(isDisabled);
```

In HTML zeigt das Vorhandensein boolescher Attribute wie `disabled` an, dass die jeweilige Eigenschaft aktiv ist.

Deshalb ist es bei der Prüfung des `disabled`-Attributs angebracht zu untersuchen, ob das Attribut vorhanden ist.

### Attribute aktualisieren

```dart
State('save-button').setAttributes(
  Attributes(
    disabled: .no,
    title: HtmlTitle('Du kannst jetzt speichern.'),
  ),
);
```

Um den Aktivierungszustand des Buttons zu ändern, gibt es auch eine kürzere Methode.

```dart
State('save-button').setEnabled(true);
```

### Ereignisse aktualisieren

Du kannst die auf einem Block vorhandenen Ereignis-Listener zur Laufzeit ändern.

```dart
State('save-button').setEvents({
  'click': (details) {
    print('Neue Klick-Aktion ausgeführt.');
  },
  'mouseenter': (details) {
    print('Maus befindet sich über dem Button.');
  },
});
```

`setEvents()` ersetzt die bestehende Ereignismenge durch die übergebene neue Ereignismenge.

Um alle Ereignis-Listener zu entfernen, kannst du eine leere Collection übergeben.

```dart
State('save-button').setEvents({});
```

Die bei diesen Vorgängen verwendeten `State`-Methoden arbeiten mit den Elementen im Browser. Daher muss der jeweilige Block bereits erstellt und erreichbar sein.

[Quellcode ansehen | State-Operationen](https://github.com/Welverus/Tutisella/blob/main/lib/src/utils/state/state_operations.dart)

## 13. Praxisbeispiel: Favoriten-Button

Führen wir nun die gelernten Funktionen zusammen und erstellen eine Oberfläche, auf der wir den Favoriten-Status eines Buchs umschalten können.

```dart
import 'package:tutisella/tutisella.dart';

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) => [
      Block.h1('Çalıkuşu'),

      Block.button(
        id: 'favorite',
        text: 'Favorit',
        attributes: Attributes(
          ariaPressed: .falseValue,

          dataAttributes: {
            'book-id': HtmlDataValue.text('42'),
          },

          onMouseEnter: HtmlOnMouseEnter((details) {
            State('hint').setText(
              'Klicken, um den Favoriten-Status zu ändern.',
            );
          }),

          onMouseLeave: HtmlOnMouseLeave((details) {
            State('hint').setText('');
          }),

          onClick: HtmlOnClick((details) {
            final button = State('favorite');
            final attributes = button.getAttributes();

            final selected =
                attributes['aria-pressed'] == 'true';

            button.setAttributes(
              Attributes(
                ariaPressed: HtmlAriaPressed.fromBool(
                  !selected,
                ),
              ),
            );

            State('result').setText(
              selected
                  ? 'Aus den Favoriten entfernt.'
                  : 'Zu den Favoriten hinzugefügt.',
            );
          }),
        ),
      ),

      Block.p('', id: 'hint'),

      Block.p(
        'Noch nicht ausgewählt.',
        id: 'result',
      ),
    ],
  ),
];
```

Schauen wir uns die Vorgänge an, die wir in dieser Anwendung durchgeführt haben.

1. Mit `dataAttributes` haben wir dem Button eine Buchnummer angehängt.
2. Mit `ariaPressed` haben wir den Anfangszustand des Buttons festgelegt.
3. Mit `onMouseEnter` haben wir erkannt, wenn der Mauszeiger über den Button bewegt wird.
4. Mit `onMouseLeave` haben wir den Hinweistext entfernt.
5. Mit `onClick` haben wir den Klick des Benutzers abgefangen.
6. Mit `getAttributes()` haben wir den aktuellen Favoriten-Status ausgelesen.
7. Mit `setAttributes()` haben wir den Zustand des Buttons geändert.
8. Mit `setText()` haben wir dem Benutzer das Ergebnis der Aktion mitgeteilt.

Das Attribut `aria-pressed` wird verwendet, um unterstützenden Technologien den Zustand von umschaltbaren Buttons mitzuteilen.

In diesem Beispiel wird die Favoriten-Information nur auf der aktuellen Oberfläche gehalten. Wenn die Information dauerhaft gespeichert bleiben soll, musst du ein Speichersystem oder einen Serverdienst verwenden.

[MDN | Das Attribut aria-pressed](https://developer.mozilla.org/en-US/docs/Web/Accessibility/ARIA/Reference/Attributes/aria-pressed)

## 14. Wie funktionieren Ereignisse im Hintergrund?

Vielleicht fragst du dich, wie die in Tutisella! definierten Dart-Funktionen in das HTML-Dokument übertragen werden.

Schauen wir uns den folgenden Block an.

```dart
Block.button(
  id: 'example',
  text: 'Klicken',
  onClick: (details) {
    print('Geklickt.');
  },
)
```

Wenn der Server diese Komponente in das HTML-Format umwandelt, erzeugt er eine Ausgabe ähnlich der folgenden.

```html
<button
  id="example"
  type="button"
  data-tutisella-id="0"
>
  Klicken
</button>
```

Du kannst erkennen, dass in HTML kein `onclick`-Attribut vorhanden ist.

Tutisella! speichert Ereignisfunktionen in einer von den HTML-Attributen getrennten Collection.

Die Eigenschaft `events` in der Klasse `Attributes` arbeitet im Wesentlichen nach der folgenden Logik.

```dart
Map<String, EventCallback> get events => {
  if (onClick != null)
    'click': onClick!.callback,

  if (onMouseEnter != null)
    'mouseenter': onMouseEnter!.callback,

  if (onMouseLeave != null)
    'mouseleave': onMouseLeave!.callback,
};
```

Wenn das clientseitige JavaScript ausgeführt wird, wertet Tutisella! den Block-Baum aus, findet die entsprechenden HTML-Elemente und verknüpft die Ereignis-Listener über den Mechanismus `addEventListener()` des Browsers.

Vereinfacht können wir diesen Ablauf wie folgt darstellen.

```text
Attributes
    │
    ├── toMap()
    │     └── HTML-Attribute
    │
    └── events
          └── Dart-Ereignisfunktionen
                    │
                    ▼
            Client wird gestartet
                    │
                    ▼
          HTML-Element wird über
          data-tutisella-id gefunden
                    │
                    ▼
            addEventListener()
                    │
                    ▼
             Benutzeraktion
                    │
                    ▼
          EventDetails wird erstellt
                    │
                    ▼
          Dart-Funktion wird ausgeführt
```

Wenn die Oberfläche neu ausgewertet wird, überprüft Tutisella! auch die bestehenden Ereignisverbindungen. Es aktualisiert die Funktionen von weiterhin verwendeten Listenern und entfernt nicht mehr verwendete Verbindungen.

Dieser Mechanismus verhindert, dass dasselbe Ereignis bei Oberflächenaktualisierungen unnötigerweise mehrfach gebunden wird.

- [Quellcode ansehen | Erstellung von HTML-Attributen](https://github.com/Welverus/Tutisella/blob/main/lib/src/attributes/html_attribute_value.dart)
- [Quellcode ansehen | Erstellung der Ereignis-Collection](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/attributes/attributes.dart#L1016-L1131)
- [Quellcode ansehen | Bindung von Ereignissen an HTML-Elemente](https://github.com/Welverus/Tutisella/blob/b8aa7f45703d6cf5961d4ca381ac8c78e38edcbc/lib/src/utils/state/reactive_web.dart#L168-L297)

## Zusammenfassung

In Tutisella! werden Struktur, Erscheinungsbild, Attribute und Benutzerinteraktionen einer Komponente über verschiedene miteinander verbundene Klassen verwaltet.

| Klasse | Zuständigkeit |
|---|---|
| `Block` | Struktur und Inhalt der Komponente |
| `Decoration` | CSS-Eigenschaften der Komponente |
| `Attributes` | HTML-Attribute und Ereignisdefinitionen |
| `EventDetails` | Informationen zum eingetretenen Ereignis |
| `EventTargetDetails` | Eigenschaften des mit dem Ereignis verknüpften Ziels |
| `State` | Auslesen und Aktualisieren der Komponente zur Laufzeit |

Indem du diese Strukturen gemeinsam einsetzt, kannst du Komponenten entwickeln, die auf Benutzerinteraktionen reagieren, ihren eigenen Zustand aktualisieren können und Browserfunktionen nutzen.
