# Zustandsverwaltung

Eine Anwendung ist eine Struktur, die mit dem Benutzer spricht. Der Benutzer drückt auf einen Button, gibt etwas ein, trifft eine Auswahl und erwartet, dass sich der Bildschirm entsprechend ändert. Wenn sich die auf dem Bildschirm angezeigten Daten im Laufe der Zeit ändern, nennt man das **Zustand** (State).

In Tutisella! gibt es zwei Werkzeuge, um den Zustand zu verwalten.

| Werkzeug | Was es tut |
|---|---|
| `setState()` | Wertet die gesamte Seite neu aus und aktualisiert nur die geänderten Stellen. |
| `State('id')` | Ändert einen einzelnen Block direkt über seine ID. |

In diesem Abschnitt lernst du, wie beide funktionieren, wann welches gewählt werden sollte und welche Fehler häufig gemacht werden.

## 1. Wo wird der Zustand gespeichert?

In Tutisella! wird der Zustand nicht in einer speziellen Klasse, sondern in einfachen Dart-Variablen gespeichert.

```dart
int counter = 0;
```

Diese Variable wird außerhalb der Funktion `builder` definiert. Dadurch behält sie ihren Wert, wenn die Seite neu gezeichnet wird.

> Zustandsvariablen leben im Speicher des Browsers. Wenn die Seite vollständig neu geladen wird, kehren sie zu ihrem Anfangswert zurück. Der Server sieht diese Werte nicht. Für dauerhafte Daten siehe den Abschnitt [Sitzung und Speicher](/docs/storage).

### Die Variable innerhalb von builder definieren

Dies ist der häufigste Fehler.

```dart
Page(
  path: '/',
  builder: (data) {
    int counter = 0;
    return [
      .p('Wert: $counter'),
      .button(
        text: 'Erhöhen',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

In diesem Code steigt der Zähler niemals. Denn wenn `setState()` aufgerufen wird, läuft `builder` erneut und `counter` wird jedes Mal von Grund auf neu definiert. Verschiebe die Variable aus `builder` heraus.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .p('Wert: $counter'),
      .button(
        text: 'Erhöhen',
        onClick: (details) {
          counter++;
          setState();
        },
      ),
    ];
  },
)
```

## 2. Wie funktioniert setState()?

Wenn `setState()` aufgerufen wird, passiert der Reihe nach Folgendes.

1. Die Funktion `builder` der Seite wird erneut ausgeführt.
2. Die neu entstandene Benutzeroberfläche wird mit der vorhandenen Oberfläche im Browser verglichen.
3. Nur die geänderten Elemente, Attribute und Texte werden aktualisiert.
4. Ereignisfunktionen werden mit den neuen Werten neu registriert.

Die Seite wird nicht neu geladen und es geht keine Anfrage an den Server. Alles geschieht im Browser.

```dart
int counter = 0;

Page(
  path: '/',
  builder: (data) {
    return [
      .column(
        gap: .px(12),
        contents: [
          .h1('Zähler'),
          .p('Aktueller Wert: $counter'),
          .button(
            text: 'Erhöhen',
            onClick: (details) {
              counter++;
              setState();
            },
          ),
        ],
      ),
    ];
  },
)
```

Hier wird nur der Text `Aktueller Wert` aktualisiert. Überschrift und Button bleiben unverändert.

### Ereignisfunktionen bleiben immer aktuell

Jedes Mal, wenn `setState()` aufgerufen wird, werden auch die Ereignisfunktionen erneuert. Daher sieht eine Ereignisfunktion immer die aktuellsten Werte der Variablen.

## 3. Welches Element ist welches?

Wenn der Browser die neue Benutzeroberfläche mit der alten abgleicht, muss er wissen, welches Element welches ist. Tutisella! macht das auf zwei Arten.

- Wenn du dem Block eine `id` gegeben hast, erfolgt der Abgleich über diese ID.
- Wenn du keine `id` angegeben hast, werden die Position und der Stil des Blocks in der Struktur verwendet.

Meistens reicht Letzteres aus. Bei Strukturen wie Listen, in denen Elemente hinzugefügt oder entfernt werden können, ist es jedoch sicherer, jedem Element eine feste `id` zu geben.

```dart
List<String> tasks = ['Milch kaufen', 'Code schreiben'];

.column(
  contents: [
    for (final task in tasks)
      .p(task, id: 'task-$task'),
  ],
)
```

`id`-Werte müssen auf der Seite eindeutig sein.

### Eingabefelder

Wenn der Benutzer etwas in ein Eingabefeld schreibt, löscht `setState()` diesen Text nicht. Das Feld wird nur dann aktualisiert, wenn sich der Wert von `value` innerhalb von `builder` ändert.

```dart
String name = '';

.inputText(
  id: 'name',
  placeholder: 'Dein Name',
  onInput: (details) {
    name = details.value;
  },
),
.p('Hallo $name'),
```

Selbst wenn du während der Eingabe des Benutzers `setState()` nicht aufrufst, hältst du die Variable aktuell. Bei Bedarf rufst du es auf, wenn der Button geklickt wird.

## 4. Die Klasse State

Manchmal möchtest du nur eine einzige Stelle ändern. Dafür ist es unnötig, die gesamte Seite neu auszuwerten. `State` ändert einen Block direkt über seine ID.

```dart
.inputText(
  id: 'comment',
  placeholder: 'Kommentar schreiben',
  onInput: (details) {
    State('counter').setText('${details.value.length} / 200');
  },
),
.p('0 / 200', id: 'counter'),
```

Jedes Mal, wenn der Benutzer einen Buchstaben tippt, ändert sich nur der Text von `counter`. `builder` wird nicht erneut ausgeführt.

> `State` funktioniert nur bei Blöcken, denen eine `id` zugewiesen wurde. Ein Aufruf für einen Block, dessen ID nicht gefunden wird, wirft keinen Fehler, sondern tut einfach nichts.

### Änderungsoperationen

| Methode | Beschreibung |
|---|---|
| `setText(text)` | Ändert den Text und entfernt Unterblöcke. |
| `setDecoration(decoration)` | Fügt dem bestehenden Stil einen neuen Stil hinzu. |
| `setAttributes(attributes)` | Aktualisiert Attribute. `id` kann nicht geändert werden. |
| `setContents(liste)` | Ersetzt alle Unterblöcke vollständig. |
| `setBlock(block)` | Ersetzt den gesamten Block durch einen neuen. |
| `setValue(wert)` | Ändert den Wert des Eingabefelds. |
| `setChecked(markiert)` | Aktiviert oder deaktiviert das Kontrollkästchen. |
| `setEnabled(aktiv)` | Aktiviert oder deaktiviert den Block. |
| `setVisible(sichtbar)` | Zeigt den Block an oder blendet ihn aus. |
| `setEvents(ereignisse)` | Ändert die Ereignisfunktionen. |
| `addContent(block)` | Fügt am Ende einen neuen Unterblock hinzu. |
| `removeContent(id)` | Entfernt den Unterblock mit der angegebenen ID. |
| `clearContents()` | Entfernt alle Unterblöcke. |
| `remove()` | Entfernt den Block von der Seite. |
| `reset()` | Macht alle mit `State` vorgenommenen Änderungen rückgängig. |

Einem Dateiauswahlfeld (`file`) kann mit `setValue` kein nicht-leerer Wert zugewiesen werden. Dies dient der Browsersicherheit.

### Leseoperationen

| Methode | Rückgabewert |
|---|---|
| `getText()` | Der Text des Blocks. |
| `getValue()` | Der Wert des Eingabefelds. |
| `getChecked()` | Der Zustand des Kontrollkästchens. |
| `getDecoration()` | Die Inline-CSS-Werte des Blocks. |
| `getAttributes()` | Die Attribute des Blocks. |
| `getWidth()` | Breite in Pixeln. |
| `getHeight()` | Höhe in Pixeln. |
| `exists()` | Existiert der Block auf der Seite? |

Wenn der Block nicht gefunden wird, geben Lesemethoden `null` zurück.

### Fokus und Scrollen

| Methode | Beschreibung |
|---|---|
| `focus()` | Fokussiert den Block. |
| `blur()` | Hebt den Fokus auf. |
| `scrollTo()` | Scrollt den Block in den sichtbaren Bereich. |

```dart
.button(
  text: 'Zum fehlerhaften Feld springen',
  onClick: (details) {
    State('email').scrollTo();
    State('email').focus();
  },
)
```

### State-Änderungen sind dauerhaft

Dies ist das wichtigste Verhalten, das du bei der Verwendung von `State` kennen musst.

Änderungen, die du mit `State` vornimmst, bleiben auch bei nachfolgenden `setState()`-Aufrufen erhalten. Unabhängig davon, was `builder` erzeugt, wird die `State`-Änderung darüber angewendet.

```dart
String title = 'Hallo';

Page(
  path: '/',
  builder: (data) => [
    .h1(title, id: 'title'),
    .button(
      text: 'Ändern',
      onClick: (details) {
        State('title').setText('Geändert!');
      },
    ),
    .button(
      text: 'Neu zeichnen',
      onClick: (details) {
        title = 'Neuer Titel';
        setState();
      },
    ),
  ],
)
```

Wenn du zuerst auf „Ändern“ und dann auf „Neu zeichnen“ klickst, bleibt die Überschrift weiterhin `Geändert!`. Die `State`-Änderung hat Vorrang vor der Variablen `title`.

Verwende `reset()`, um die Änderungen rückgängig zu machen.

```dart
State('title').reset();
```

`reset()` löscht alle `State`-Änderungen an diesem Block und aktualisiert die Seite mit `setState()`. Wenn der Block aus der Ausgabe von `builder` verschwindet, werden auch die für ihn gespeicherten Änderungen automatisch gelöscht.

## 5. Welches soll ich wählen?

| Situation | Empfehlung |
|---|---|
| Mehrere Stellen hängen von denselben Daten ab. | `setState()` |
| Eine Liste, ein bedingter Block oder die Seitenstruktur ändert sich. | `setState()` |
| Ein einzelner Text oder Stil ändert sich. | `State` |
| Eine Operation, die bei jedem Tastenanschlag ausgeführt wird. | `State` |
| Den Wert eines Eingabefelds auslesen. | `State(...).getValue()` |
| Einen Block fokussieren oder dorthin scrollen. | `State` |

Eine einfache Regel: Wenn du Daten in einer Variable speicherst, verwende `setState()`; wenn du eine einzelne Stelle auf dem Bildschirm sofort änderst, verwende `State`.

Du kannst beide auf derselben Seite mischen. Wenn du jedoch denselben Block sowohl mit `State` als auch mit einer `builder`-Variable verwaltest, setzt sich die `State`-Änderung durch. Versuche, einen Block nur auf eine Weise zu verwalten.

## 6. Praxisbeispiel: Aufgabenliste

```dart
import 'package:tutisella/tutisella.dart';

List<String> tasks = [];

List<Page> pages() => [
  Page(
    path: '/',
    builder: (data) {
      return [
        .column(
          gap: .px(12),
          decoration: Decoration(
            maxWidth: .px(420),
          ),
          contents: [
            .h1('Aufgaben'),
            .inputText(
              id: 'task-input',
              placeholder: 'Neue Aufgabe',
            ),
            .button(
              text: 'Hinzufügen',
              onClick: (details) {
                final text = State('task-input').getValue();
                if (text == null || text.trim().isEmpty) {
                  return;
                }
                tasks.add(text.trim());
                State('task-input').setValue('');
                setState();
              },
            ),
            .p('${tasks.length} Aufgaben vorhanden', id: 'summary'),
            for (int i = 0; i < tasks.length; i++)
              .row(
                id: 'task-$i',
                gap: .px(8),
                contents: [
                  .p(tasks[i]),
                  .button(
                    text: 'Löschen',
                    onClick: (details) {
                      tasks.removeAt(i);
                      setState();
                    },
                  ),
                ],
              ),
          ],
        ),
      ];
    },
  ),
];
```

Achte darauf, wie in diesem Beispiel beide Werkzeuge zusammen verwendet werden.

- Da die Aufgabenliste in einer Variable liegt, wurde `setState()` verwendet.
- Der Wert des Eingabefelds wurde mit `State` ausgelesen und geleert. Denn dabei handelt es sich nicht um Daten, sondern um eine unmittelbare Oberflächenaktion.

## 7. Overlay-Strukturen

Benachrichtigungen und Fenster, die mit `showToast`, `showModal` und `showDialog` geöffnet wurden, gehen beim Aufruf von `setState()` nicht verloren. Diese Strukturen bleiben erhalten, während die Seite neu gezeichnet wird.

Einzelheiten findest du im Abschnitt [Toast, Modal und Dialog](/docs/toast-modal-dialog).

## 8. Wenn sich die Seite ändert

`setState()` funktioniert nur für die aktuell geöffnete Seite. Wenn der Benutzer zu einer anderen Seite gewechselt hat, wird ein verspäteter `setState()`-Aufruf von der alten Seite stillschweigend ignoriert. Dadurch beschädigen Timer oder ausstehende Vorgänge nicht die falsche Seite.

Dieselbe Regel gilt auch für `State`.

## 9. Verhalten auf dem Server

`setState()` und `State` sind nur im Browser sinnvoll.

- Auf dem Server tut `setState()` nichts.
- Auf dem Server tun die Methoden von `State` nichts, und Lesemethoden geben `null` zurück.

Führe diese Aufrufe daher in Ereignisfunktionen oder innerhalb von `pageStarted` aus. Für die Unterscheidung zwischen Server und Client siehe den Abschnitt [Server- und Client-Kommunikation](/docs/server-and-client).

## 10. Häufige Fehler

**Der Zähler steigt nicht.**
Du hast die Variable innerhalb von `builder` definiert. Sie wird bei jedem Neuzeichnen zurückgesetzt. Nimm die Variable aus `builder` heraus.

**Die Variable hat sich geändert, aber der Bildschirm nicht.**
Du hast vergessen, `setState()` aufzurufen. Eine Variable allein aktualisiert die Benutzeroberfläche nicht.

**Der `State`-Aufruf tut nichts.**
Du hast dem Block keine `id` gegeben, die `id` ist falsch geschrieben oder der Block existiert aktuell nicht auf der Seite. Du kannst dies mit `State('id').exists()` prüfen.

**Wenn sich `builder` ändert, ändert sich der Bildschirm nicht.**
Du hast diesen Block zuvor mit `State` geändert. Die Änderung ist dauerhaft. Bereinige sie mit `reset()`.

**Listenelemente geraten durcheinander.**
Gib den Elementen eine feste und eindeutige `id`.

**Die Seite friert ein.**
Du hast `setState()` innerhalb von `builder` aufgerufen. Jedes Zeichnen löst ein weiteres Zeichnen aus. `setState()` darf nur in Ereignisfunktionen oder verzögerten Vorgängen aufgerufen werden.

**Ich rufe `setState()` zu oft auf, die Seite ist langsam geworden.**
Jeder Aufruf führt die Funktion `builder` aus. Wenn du mehrere Variablen geändert hast, aktualisiere zuerst alle und rufe dann ein einziges `setState()` auf. Verwende `State` für häufig wiederholte kleine Aktualisierungen.

## Zusammenfassung

| Information | Beschreibung |
|---|---|
| Wo liegt der Zustand? | In Dart-Variablen außerhalb von `builder`. |
| `setState()` | Führt `builder` neu aus und aktualisiert nur die Unterschiede. |
| `State('id')` | Ändert oder liest einen einzelnen Block direkt. |
| `State` ist dauerhaft | Wird über die Ausgabe von `builder` angewendet und mit `reset()` gelöscht. |
| `id` ist wichtig | Erforderlich für den Abgleich und für `State`. |
| Nur im Browser | Auf dem Server laufen diese Aufrufe ins Leere. |