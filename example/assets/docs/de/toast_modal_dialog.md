# Toast, Modal und Dialog

Um dem Benutzer das Ergebnis einer Aktion anzuzeigen, ein Auswahlmenü von unten einzublenden oder ein Bestätigungsfenster in der Seitenmitte zu öffnen, musst du das Seitenlayout nicht verändern. Tutisella! stellt diese als schwebende Ebenen über der Seite dar.

| Werkzeug | Wann wird es verwendet? |
|---|---|
| `showToast` | Um eine kurze Information, eine Erfolgs- oder eine Fehlermeldung anzuzeigen. |
| `showModal` | Um eine Schaltflächen- oder Aktionsliste anzuzeigen, die sich vom unteren Bildschirmrand öffnet. |
| `showDialog` | Um ein Bestätigungs- oder Informationsfenster mit benutzerdefiniertem Inhalt in der Bildschirmmitte zu öffnen. |

Diese drei Strukturen verschwinden nicht, wenn `setState()` aufgerufen wird, und behalten ihren Platz auf der aktuellen Seite. Indem du den inneren Blöcken eine `id` gibst, kannst du sie auch über `State` aktualisieren.

## 1. Toast-Benachrichtigungen

Für schnelle Nachrichten kannst du die vorgefertigten Hilfsfunktionen verwenden.

```dart
.button(
  text: 'Speichern',
  onClick: (details) {
    showSuccessToast('Änderungen gespeichert.');
  },
)
```

Es gibt vier vorgefertigte Benachrichtigungstypen. Jeder erscheint mit einem farbigen Streifen am linken Rand.

| Funktion | Farbe | Verwendung |
|---|---|---|
| `showSuccessToast` | Grün | Erfolgreiche Aktion |
| `showErrorToast` | Rot | Fehlerzustand |
| `showWarningToast` | Orange | Warnung |
| `showInfoToast` | Blau | Allgemeine Information |

Alle diese Funktionen akzeptieren die Parameter `position` und `duration`.

```dart
showErrorToast(
  'Verbindung konnte nicht hergestellt werden.',
  position: .topRight,
  duration: Duration(seconds: 3),
);
```

### Toast mit benutzerdefiniertem Inhalt

Verwende `showToast`, um statt Text einen beliebigen `Block` anzuzeigen oder alle Einstellungen zu steuern.

```dart
showToast(
  content: .row(
    gap: .px(8),
    contents: [
      .p('Datei hochgeladen.'),
      .button(
        text: 'Rückgängig',
        onClick: (details) {
          print('Rückgängig gemacht.');
        },
      ),
    ],
  ),
  position: .bottomRight,
  duration: Duration(seconds: 6),
);
```

| Parameter | Standardwert | Beschreibung |
|---|---|---|
| `content` | erforderlich | Der Block, der in der Benachrichtigung angezeigt wird. |
| `position` | `bottomCenter` | Position auf dem Bildschirm. |
| `duration` | 5 Sekunden | Dauer bis zum automatischen Schließen. |
| `animationDuration` | 400 ms | Dauer der Ein- und Ausblendanimation. |
| `autoDismiss` | `true` | Soll sich die Benachrichtigung nach Ablauf der Zeit selbst schließen? |
| `swipeToDismiss` | `true` | Soll sie durch Wischen zur Seite geschlossen werden können? |
| `pauseOnHover` | `true` | Soll der Timer beim Überfahren mit der Maus anhalten? |
| `showCloseButton` | `true` | Soll rechts eine Schließen-Schaltfläche angezeigt werden? |
| `decoration` | `null` | Zusätzliche CSS-Eigenschaften für das Benachrichtigungsfeld. |
| `onTap` | `null` | Wird ausgeführt, wenn auf die Benachrichtigung geklickt wird. |
| `onClose` | `null` | Wird ausgeführt, wenn die Benachrichtigung vollständig geschlossen wurde. |

### Benachrichtigungspositionen (ToastPosition)

| Wert | Position |
|---|---|
| `ToastPosition.topLeft` | Oben links |
| `ToastPosition.topCenter` | Oben mittig |
| `ToastPosition.topRight` | Oben rechts |
| `ToastPosition.bottomLeft` | Unten links |
| `ToastPosition.bottomCenter` | Unten mittig |
| `ToastPosition.bottomRight` | Unten rechts |

### Benachrichtigung per Code schließen

`showToast` und die vorgefertigten Hilfsfunktionen geben die ID der Benachrichtigung (`String?`) zurück. Mit dieser ID kannst du die Benachrichtigung jederzeit schließen.

```dart
final toastId = showInfoToast(
  'Wird geladen...',
  duration: Duration(seconds: 30),
);

removeToast(toastId);
```

Um alle Benachrichtigungen auf der Seite auf einmal zu schließen, wird `removeAllToasts()` verwendet.

## 2. Modal (Unteres Menü)

`showModal` ist ein Auswahlmenü, das vom unteren Bildschirmrand nach oben gleitet. Es eignet sich besonders für Aktionslisten.

```dart
.button(
  text: 'Aktionen',
  onClick: (details) async {
    final secim = await showModal(
      title: 'Dateiaktionen',
      buttons: [
        modalButton(
          'Bearbeiten',
          result: 'edit',
        ),
        modalButton(
          'Löschen',
          result: 'delete',
          decoration: Decoration(color: Color(0xEF4444)),
        ),
      ],
    );
    if (secim == 'delete') {
      showWarningToast('Löschen ausgewählt.');
    }
  },
)
```

`showModal` gibt ein `Future` zurück. Je nachdem, welche Schaltfläche gedrückt wird, wird der `result`-Wert dieser Schaltfläche zurückgegeben. Wenn der Benutzer durch Klicken außerhalb oder mit der `Esc`-Taste schließt, wird `null` zurückgegeben.

### modalButton

`modalButton` erstellt eine vorgefertigte, für das Modal passende Schaltfläche. Beim Klicken schließt sie das Modal mit dem `result`-Wert und führt, falls vorhanden, die Funktion `onTap` aus.

| Parameter | Typ | Beschreibung |
|---|---|---|
| `text` | `String` | Beschriftung der Schaltfläche. Erforderlich. |
| `icon` | `Block?` | Symbol oder Block, der links vom Text angezeigt wird. |
| `decoration` | `Decoration?` | Zusätzliche Darstellungsoptionen. |
| `onTap` | `Function?` | Zusätzliche Aktion, die beim Klicken ausgeführt wird. |
| `result` | `dynamic` | Rückgabewert von `showModal`. |

### Parameter von showModal

| Parameter | Standardwert | Beschreibung |
|---|---|---|
| `title` | erforderlich | Überschrift oben im Menü. |
| `buttons` | erforderlich | Liste der Blöcke, die im Menü aufgelistet werden. |
| `decoration` | `null` | Zusätzliche CSS-Eigenschaften des Menükörpers. |
| `titleDecoration` | `null` | Zusätzliche CSS-Eigenschaften des Überschriftstextes. |
| `maxHeight` | `70` | Maximale Höhe des Menüs (Prozentsatz des Bildschirms, zwischen 10 und 100). |
| `dismissible` | `true` | Soll es sich beim Klicken auf den Hintergrund schließen? |
| `closeOnEscape` | `true` | Soll es sich mit der `Esc`-Taste schließen? |
| `animationDuration` | 300 ms | Dauer der Ein- und Ausblendanimation. |

Wenn du deine eigene Schaltfläche verwendest, kannst du `closeModal(wert)` aufrufen, um das Modal zu schließen.

```dart
closeModal('ok');
```

## 3. Dialog (Zentrales Fenster)

`showDialog` ist ein Fenster mit freiem Inhalt, das in der Seitenmitte geöffnet wird. Es wird verwendet, um eine Bestätigung einzuholen, eine Warnung anzuzeigen oder ein Formular darin unterzubringen.

```dart
.button(
  text: 'Konto löschen',
  onClick: (details) async {
    final onay = await showDialog(
      label: 'Löschbestätigung',
      content: .column(
        gap: .px(16),
        decoration: Decoration(
          width: .px(320),
        ),
        contents: [
          .h3('Bist du sicher?'),
          .p('Dieser Vorgang kann nicht rückgängig gemacht werden.'),
          .row(
            gap: .px(8),
            contents: [
              .button(
                text: 'Abbrechen',
                onClick: (details) => closeDialog(false),
              ),
              .button(
                text: 'Ja, löschen',
                decoration: Decoration(backgroundColor: Color(0xEF4444)),
                onClick: (details) => closeDialog(true),
              ),
            ],
          ),
        ],
      ),
    );
    if (onay == true) {
      showSuccessToast('Konto gelöscht.');
    }
  },
)
```

Auch `showDialog` gibt ein `Future` zurück. Der Wert, den du mit `closeDialog(wert)` übergibst, wird das Ergebnis von `await showDialog(...)`. Wenn der Benutzer das Fenster selbst schließt, wird `null` zurückgegeben.

### Parameter von showDialog

| Parameter | Standardwert | Beschreibung |
|---|---|---|
| `content` | erforderlich | Der Block, der im Fenster angezeigt wird. |
| `dismissible` | `true` | Soll es sich beim Klicken auf den Hintergrund schließen? |
| `closeOnEscape` | `true` | Soll es sich mit der `Esc`-Taste schließen? |
| `animationDuration` | 200 ms | Dauer der Ein- und Ausblendanimation. |
| `label` | `'Dialog'` | Barrierefreiheits-Label für Screenreader. |

> Solange ein Modal oder Dialog geöffnet ist, wird das Scrollen der Hintergrundseite automatisch gesperrt. Sobald das Fenster geschlossen wird, wird die Sperre aufgehoben.

## 4. Gemeinsame Gestaltung über das Theme

Über `TutisellaTheme` kannst du den Standardstil aller Benachrichtigungen, Modals und Dialoge an einer einzigen Stelle festlegen.

```dart
final theme = TutisellaTheme(
  toast: Decoration(
    borderRadius: .px(14),
  ),
  modal: Decoration(
    backgroundColor: Color(0x141414),
  ),
  dialog: Decoration(
    borderRadius: .px(16),
    padding: .px(24),
  ),
);
```

## 5. Reduzierte Bewegung und Seitenwechsel

- Wenn im Betriebssystem des Benutzers die Einstellung zur Reduzierung von Bewegungen aktiviert ist, erfolgen die Öffnungsanimationen von Modal und Dialog ohne Zeitverzögerung.
- Beim Wechsel zu einer anderen Seite mit `Navigator` werden alle geöffneten Toast-, Modal- und Dialog-Fenster automatisch geschlossen.

## 6. Server und Client

Diese Fenster und Benachrichtigungen funktionieren nur im Browser.

- Werden `showToast`, `showModal` und `showDialog` serverseitig aufgerufen, wird eine Warnmeldung protokolliert und `null` zurückgegeben.
- `removeToast`, `removeAllToasts`, `closeModal` und `closeDialog` bewirken auf dem Server nichts.

Verwende diese Funktionen daher nur in browserseitigen Ereignissen wie Klicks, Formularübermittlungen oder `pageStarted`.

## 7. Häufige Fehler

**Ich habe `showDialog` oder `showModal` aufgerufen, aber die nächste Zeile wurde ausgeführt, bevor sich das Fenster geschlossen hat.**
Um auf das Ergebnis zu warten, musst du vor den Aufruf `await` und vor die Ereignisfunktion `async` setzen.

**Anstelle der Schließen-Schaltfläche in `showToast` wurde auch das Klick-Ereignis für die gesamte Benachrichtigung ausgelöst.**
Die integrierte Schließen-Schaltfläche stoppt die Ereignisweitergabe selbstständig. Wenn du deine eigene Schaltfläche in `content` platziert hast und `onTap` definiert ist, rufe innerhalb der Schaltfläche `details.stopPropagation()` auf.

**Ich möchte nicht, dass sich das Fenster schließt, wenn der Benutzer außerhalb klickt.**
Übergib bei einem zwingenden Bestätigungsfenster `dismissible: false` und `closeOnEscape: false`. Steuere das Schließen ausschließlich über deine eigenen Schaltflächen mit `closeDialog(...)` oder `closeModal(...)`.

**Ich habe es innerhalb von `builder` aufgerufen, aber es wurde nichts angezeigt.**
`builder` wird auf dem Server und während des Renderns ausgeführt. Um Benachrichtigungen oder Fenster anzuzeigen, verwende Ereignisfunktionen oder den Lebenszyklus `pageStarted`.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| Schnelle Statusmeldung | `showSuccessToast`, `showErrorToast`, `showWarningToast`, `showInfoToast` |
| Anpassbare Benachrichtigung | `showToast`, `removeToast`, `removeAllToasts` |
| Von unten öffnendes Auswahlmenü | `showModal`, `modalButton`, `closeModal` |
| Mittig öffnendes benutzerdefiniertes Fenster | `showDialog`, `closeDialog` |
| Globales Styling über das Theme | `TutisellaTheme(toast: ..., modal: ..., dialog: ...)` |