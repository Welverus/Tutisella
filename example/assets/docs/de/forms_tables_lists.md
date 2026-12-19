# Formular, Tabelle und Liste

Ein großer Teil moderner Webanwendungen basiert darauf, Daten von Nutzern entgegenzunehmen, sie übersichtlich darzustellen und als Listenpunkte auszugeben. Tutisella! stellt dafür die Blöcke `Form`, `Table` und `ListView` bereit, die direkt der jeweiligen HTML-Struktur entsprechen.

| Klasse | Kurzformen | Wofür wird sie verwendet? |
|---|---|---|
| `Form` | `.form`, `.fieldset`, `.legend`, `.formLabel`, `.output` | Datenerfassung, Gruppierung und Validierung von Nutzereingaben. |
| `Table` | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` | Datentabellen aus Zeilen und Spalten. |
| `ListView` | `.unordered`, `.ordered`, `.item`, `.description` | Ungeordnete, geordnete und Beschreibungslisten. |

## 1. Formulare

Um ein Formular zu erstellen, wird `Block.form(...)` oder `.form(...)` verwendet. Darin werden Eingabefelder, Beschriftungen und ein Absende-Button platziert.

### Formular-Komponenten

| Block | Beschreibung |
|---|---|
| `.form(...)` | Formular-Container (`method` ist standardmäßig `'post'`). |
| `.fieldset(...)` | Gruppiert zusammengehörige Felder; kann mit `disabled` geschlossen deaktiviert werden. |
| `.legend(...)` | Gibt einer `fieldset`-Gruppe eine Überschrift. |
| `.formLabel(...)` | Verknüpft über `forId` eine Beschriftung mit einem Eingabefeld. |
| `.output(...)` | Zeigt das Ergebnis einer Berechnung oder Aktion an. |
| `.submit(...)` | Button zum Absenden des Formulars (`type="submit"`). |
| `.reset(...)` | Button zum Zurücksetzen des Formulars (`type="reset"`). |

### Praxisbeispiel: Registrierungsformular

Um ein Neuladen der Seite im Browser zu verhindern, wird in `onSubmit` die Methode `details.preventDefault()` aufgerufen. Werte werden mit `State('id').getValue()` ausgelesen oder über `Client.send()` an den Server gesendet.

```dart
.form(
  onSubmit: (details) async {
    details.preventDefault();
    final name = State('full-name').getValue() ?? '';
    final email = State('user-email').getValue() ?? '';
    final role = State('user-role').getValue() ?? 'member';
    final accepted = State('terms').getChecked() ?? false;
    if (name.trim().isEmpty) {
      showWarningToast('Vor- und Nachname dürfen nicht leer sein.');
      State('full-name').focus();
      return;
    }
    if (!accepted) {
      showWarningToast('Du musst den Bedingungen zustimmen.');
      return;
    }
    final result = await Client.send('/api/register', {
      'name': name.trim(),
      'email': email.trim(),
      'role': role,
    });
    if (result != null && result['ok'] == true) {
      showSuccessToast('Registrierung abgeschlossen.');
    } else {
      showErrorToast('Bei der Registrierung ist ein Fehler aufgetreten.');
    }
  },
  contents: [
    .fieldset(
      contents: [
        .legend('Kontodaten'),
        .column(
          gap: .px(12),
          contents: [
            .formLabel('Vor- und Nachname', forId: 'full-name'),
            .inputText(
              id: 'full-name',
              name: 'name',
              placeholder: 'Dein Vor- und Nachname',
              isRequired: true,
            ),
            .formLabel('E-Mail', forId: 'user-email'),
            .email(
              id: 'user-email',
              name: 'email',
              placeholder: 'beispiel@seite.de',
              isRequired: true,
            ),
            .formLabel('Rolle', forId: 'user-role'),
            .select(
              id: 'user-role',
              name: 'role',
              contents: [
                .option('Mitglied', value: 'member', selected: true),
                .option('Autor', value: 'author'),
                .option('Administrator', value: 'admin'),
              ],
            ),
            .row(
              gap: .px(8),
              crossAlignment: .center,
              contents: [
                .checkbox(id: 'terms', name: 'terms', isRequired: true),
                .formLabel('Ich akzeptiere die Nutzungsbedingungen', forId: 'terms'),
              ],
            ),
            .row(
              gap: .px(8),
              contents: [
                .submit('Registrieren'),
                .reset('Zurücksetzen'),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
)
```

### Auswahlliste gruppieren (.optionGroup)

Um lange `.select(...)`-Listen thematisch zu unterteilen, kannst du `.optionGroup` verwenden.

```dart
.select(
  id: 'city',
  contents: [
    .optionGroup(
      label: 'Marmara',
      contents: [
        .option('Istanbul', value: '34'),
        .option('Bursa', value: '16'),
      ],
    ),
    .optionGroup(
      label: 'Zentralanatolien',
      contents: [
        .option('Ankara', value: '06'),
        .option('Konya', value: '42'),
      ],
    ),
  ],
)
```

### Live-Berechnung und .output()

```dart
.row(
  gap: .px(8),
  crossAlignment: .center,
  contents: [
    .number(
      id: 'price',
      value: 100,
      min: 0,
      onInput: (details) {
        final raw = num.tryParse(details.value) ?? 0;
        State('total-out').setText('Inkl. MwSt.: ${(raw * 1.2).toStringAsFixed(2)} EUR');
      },
    ),
    .output(
      id: 'total-out',
      forId: 'price',
      value: 'Inkl. MwSt.: 120.00 EUR',
    ),
  ],
)
```

## 2. Tabellen

Tabellen werden über `Table.create` (`.table`) aufgebaut. Die Parameter `headers`, `rows`, `footer` und `caption` kannst du zentral an einer Stelle übergeben.

### Tabellen-Komponenten

| Block | HTML-Entsprechung | Beschreibung |
|---|---|---|
| `.table(...)` | `table` | `rows` ist erforderlich. `headers`, `footer`, `caption` sind optional. |
| `.tableRow(...)` | `tr` | Eine Tabellenzeile. Unterstützt `onClick`. |
| `.tableHeader(...)` | `th` | Kopfzelle (`scope`, `colSpan`, `rowSpan`). |
| `.tableCell(...)` | `td` | Datenzelle (`colSpan`, `rowSpan`, `onClick`). |
| `.tableHead(...)` | `thead` | Wenn du `thead` manuell umschließen möchtest. |
| `.tableBody(...)` | `tbody` | Wenn du `tbody` manuell umschließen möchtest. |
| `.tableFoot(...)` | `tfoot` | Wenn du `tfoot` manuell umschließen möchtest. |

### Praxisbeispiel: Produkttabelle

```dart
.table(
  caption: 'Monatliche Verkaufsübersicht',
  headers: [
    .tableRow(
      contents: [
        .tableHeader('Produkt', scope: 'col'),
        .tableHeader('Anzahl', scope: 'col'),
        .tableHeader('Betrag', scope: 'col'),
      ],
    ),
  ],
  rows: [
    .tableRow(
      onClick: (details) => showInfoToast('Zeile Notizbuch ausgewählt.'),
      contents: [
        .tableCell(text: 'Notizbuch'),
        .tableCell(text: '12'),
        .tableCell(text: '600 EUR'),
      ],
    ),
    .tableRow(
      contents: [
        .tableCell(text: 'Stift'),
        .tableCell(text: '30'),
        .tableCell(text: '450 EUR'),
      ],
    ),
  ],
  footer: [
    .tableRow(
      contents: [
        .tableHeader('Gesamt', scope: 'row', colSpan: 2),
        .tableCell(text: '1050 EUR'),
      ],
    ),
  ],
)
```

In `.tableCell` kannst du über den Parameter `contents` nicht nur `text`, sondern auch Buttons, Symbole oder andere Blöcke platzieren.

```dart
.tableCell(
  contents: [
    .button(
      text: 'Bearbeiten',
      onClick: (details) {
        details.stopPropagation();
        print('Bearbeiten wurde geklickt.');
      },
    ),
  ],
)
```

Wenn auch die Zeile selbst ein `onClick` besitzt, rufe `details.stopPropagation()` auf, damit ein Klick auf den Button in der Zelle nicht zusätzlich das Klickereignis der Zeile auslöst.

## 3. Listen (ListView)

Tutisella! bietet drei Arten von Listen: ungeordnete (`ul`), geordnete (`ol`) und Definitionslisten (`dl`).

### Ungeordnete Liste (.unordered)

```dart
.unordered(
  contents: [
    .item(text: 'Dart SDK'),
    .item(text: 'Tutisella-Paket'),
    .item(
      contents: [
        .link('/docs/quick-started', text: 'Schnellstart'),
      ],
    ),
  ],
)
```

### Geordnete Liste (.ordered)

`start` legt die Startnummer fest, `type` das Nummerierungsformat (`'1'`, `'a'`, `'A'`, `'i'`, `'I'`) und `reversed` die umgekehrte Reihenfolge.

```dart
.ordered(
  start: 1,
  type: '1',
  contents: [
    .item(text: 'Projekt erstellen'),
    .item(text: 'Seiten in app.dart einfügen'),
    .item(text: 'Server starten'),
  ],
)
```

### Klickbares Listenelement

Jedes `.item(...)` kann sein eigenes `onClick`-Ereignis erhalten.

```dart
String selectedItem = 'Noch nicht ausgewählt';

.column(
  gap: .px(8),
  contents: [
    .p('Auswahl: $selectedItem'),
    .unordered(
      contents: [
        for (final name in ['Apfel', 'Birne', 'Banane'])
          .item(
            id: 'fruit-$name',
            text: name,
            decoration: Decoration(cursor: .pointer),
            onClick: (details) {
              selectedItem = name;
              setState();
            },
          ),
      ],
    ),
  ],
)
```

### Beschreibungsliste (.description)

Um Begriff-und-Beschreibung-Paare anzuzeigen, werden `.description`, `.term` und `.definition` verwendet.

```dart
.description(
  contents: [
    .term('Page'),
    .definition('Repräsentiert eine einzelne Route in der Anwendung samt ihrem Inhalt.'),
    .term('Block'),
    .definition('Der grundlegende Baustein für jedes sichtbare UI-Element auf der Seite.'),
  ],
)
```

## 4. Server und Client

Alle Formular-, Tabellen- und Listenblöcke werden auf dem Server als gültige HTML-Tags erzeugt. Ereignisse wie `onSubmit`, `onInput`, `onChange` und `onClick` laufen hingegen im Browser ab.

## 5. Häufige Fehler

**Beim Klick auf den Absende-Button lädt die gesamte Seite neu.**
Du hast vergessen, in der ersten Zeile von `onSubmit` innerhalb von `.form` die Methode `details.preventDefault()` aufzurufen. Standardmäßig sendet der Browser das Formular mit einer neuen Seitenanfrage ab.

**Beim Klick auf den Text von `.formLabel` wird das Eingabefeld nicht fokussiert.**
Stelle sicher, dass der Wert von `forId` in `.formLabel` exakt mit der `id` des zugehörigen Eingabefelds übereinstimmt.

**Beim Klick auf einen Button in einer Tabellenzelle wird auch das `onClick`-Ereignis der Zeile ausgelöst.**
Rufe im `onClick`-Handler des Buttons in der Zelle `details.stopPropagation()` auf.

**Tabellenüberschriften sind nicht an den Spalten ausgerichtet.**
Stelle sicher, dass die Anzahl der Zellen in den Zeilen von `headers` mit der Anzahl der Zellen in `rows` (bzw. der Summe der `colSpan`-Werte) übereinstimmt.

## Zusammenfassung

| Anforderung | Verwenden |
|---|---|
| Formular erstellen und Absenden verwalten | `.form`, `onSubmit` + `details.preventDefault()` |
| Felder beschriften und gruppieren | `.formLabel`, `.fieldset`, `.legend`, `.output` |
| Auswahlfeld und Gruppen erstellen | `.select`, `.option`, `.optionGroup` |
| Tabelle erstellen | `.table`, `.tableRow`, `.tableHeader`, `.tableCell` |
| Geordnete oder ungeordnete Liste aufbauen | `.ordered`, `.unordered`, `.item` |
| Begriffe und Beschreibungen auflisten | `.description`, `.term`, `.definition` |
