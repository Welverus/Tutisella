# Auswahldialoge

Um vom Benutzer eine Farbe, ein Datum, eine Uhrzeit, eine Dauer, eine Zahl, eine Listenauswahl oder eine Datei abzufragen, musst du keinen Dialog von Grund auf neu entwerfen. Tutisella! bietet für all diese Fälle fertige Auswahldialoge, die mit einem einzigen Funktionsaufruf geöffnet werden.

Jeder Auswahldialog gibt ein `Future` zurück. Wenn der Benutzer die Auswahl bestätigt, wird der gewählte Wert zurückgegeben; wenn er abbricht oder das Fenster schließt, wird `null` zurückgegeben.

## 1. Übersicht der Auswahldialoge

| Kategorie | Funktion | Rückgabetyp |
|---|---|---|
| Farbe | `showColorPicker` | `Color?` |
| Datum | `showDatePicker` | `DateTime?` |
| Datumsbereich | `showDateRangePicker` | `DateTimeRange?` |
| Datum und Uhrzeit | `showDateTimePicker` | `DateTime?` |
| Uhrzeit | `showTimePicker` | `TimeOfDay?` |
| Dauer | `showDurationPicker` | `Duration?` |
| Zahl | `showNumberPicker` | `num?` |
| Einzelnes Element | `showItemPicker<T>` | `T?` |
| Mehrere Elemente | `showMultiItemPicker<T>` | `List<T>?` |
| Einzelne Datei | `showFilePicker` | `PickedFile?` |
| Mehrere Dateien | `showFilesPicker` | `List<PickedFile>?` |
| Bild | `showImagePicker` | `PickedFile?` |

> Alle Auswahldialoge werden mit `await` erwartet. Daher musst du sie innerhalb einer `async`-Ereignisfunktion aufrufen.

## 2. Farbauswahl

`showColorPicker` ermöglicht es dem Benutzer, eine Farbe aus einer Farbpalette oder über Farbkanäle auszuwählen.

```dart
.button(
  text: 'Farbe wählen',
  onClick: (details) async {
    final color = await showColorPicker(
      initialColor: Colors.turquoise,
      enableAlpha: true,
    );
    if (color != null) {
      State('preview').setDecoration(
        Decoration(backgroundColor: color),
      );
    }
  },
)
```

| Parameter | Standard | Beschreibung |
|---|---|---|
| `initialColor` | `null` | Anfangsfarbe. |
| `enableAlpha` | `true` | Zeigt die Einstellung für Transparenz (Alpha) an. |

## 3. Datums-, Datumsbereichs- und Uhrzeitauswahl

### Datumsauswahl

`firstDate` und `lastDate` sind erforderlich. Sie begrenzen den auswählbaren Datumsbereich.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

Um bestimmte Tage zu deaktivieren, kannst du `selectableDayPredicate` verwenden. Um beispielsweise Wochenenden auszuschließen:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### Datumsbereichsauswahl

Um einen Bereich zwischen zwei Daten auszuwählen, wird `showDateRangePicker` verwendet. Der Rückgabewert ist vom Typ `DateTimeRange`.

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('Tage gesamt: ${range.duration.inDays}');
}
```

### Datums- und Uhrzeitauswahl

Um sowohl den Tag als auch die Uhrzeit in einem einzigen Fenster abzufragen, wird `showDateTimePicker` verwendet.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### Uhrzeitauswahl

Um nur Stunde und Minute abzufragen, wird `showTimePicker` verwendet. Der Rückgabewert ist vom Typ `TimeOfDay`.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

Mit `TimeOfDay` kannst du auf Stunde (`hour`), Minute (`minute`), Gesamtminuten (`totalMinutes`) und den formatierten Text (`format(use24HourFormat: true)`) zugreifen. `TimeOfDay.now()` gibt die aktuelle Uhrzeit zurück.

## 4. Dauer-, Zahlen- und Listenauswahl

### Dauerauswahl

Um eine Dauer in Stunden, Minuten oder Sekunden abzufragen, wird `showDurationPicker` verwendet.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### Zahlenauswahl

Um eine Zahl in einem bestimmten Bereich und mit einer bestimmten Schrittweite auszuwählen, wird `showNumberPicker` verwendet.

```dart
final count = await showNumberPicker(
  title: 'Anzahl wählen',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### Einzel- und Mehrfachauswahl von Elementen

Um ein einzelnes Element aus einer beliebigen Liste auszuwählen, wird `showItemPicker` verwendet, und für mehrere Elemente `showMultiItemPicker`.

```dart
final city = await showItemPicker<String>(
  title: 'Stadt wählen',
  items: ['Istanbul', 'Ankara', 'Izmir', 'Bursa'],
  initialValue: 'Istanbul',
  searchable: true,
);
```

Wenn du eigene Klassen in der Liste verwendest, kannst du mit `labelBuilder` festlegen, wie sie auf dem Bildschirm angezeigt werden.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Tags',
  items: ['Dart', 'Web', 'Server', 'Spiel'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

Wenn `searchable: true` angegeben wird, erscheint über der Liste ein Suchfeld.

## 5. Datei- und Bildauswahl

Zum Auswählen von Dateien im Browser gibt es drei Funktionen. Sie geben die ausgewählte Datei direkt als im Speicher lesbare `PickedFile`-Objekte zurück.

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} Bytes)');
}
```

Um mehrere Dateien auszuwählen, wird `showFilesPicker` verwendet.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

Um nur Bilddateien zuzulassen, gibt es `showImagePicker`.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### Eigenschaften von PickedFile

| Mitglied | Typ | Beschreibung |
|---|---|---|
| `name` | `String` | Name der Datei. |
| `mimeType` | `String` | Vom Browser gemeldeter Dateityp. |
| `size` | `int` | Dateigröße in Bytes. |
| `extension` | `String` | Dateiendung (in Kleinbuchstaben). |
| `readBytes()` | `Future<Uint8List>` | Liest den Dateiinhalt als Byte-Array. |

> `showFilePicker`, `showFilesPicker` und `showImagePicker` lesen die Datei nur vom Gerät des Benutzers. Zum Hochladen auf den Server verwende die Funktion `pickFile` im Abschnitt [Datei-Upload](/docs/file-upload).

Wenn die Dateiendung nicht in der Liste der erlaubten Endungen steht, die Größe das Limit `maxFileSize` überschreitet oder mehr Dateien als `maxFiles` ausgewählt wurden, wird ein Warnprotokoll geschrieben und als Ergebnis `null` zurückgegeben.

## 6. Anpassung: Design, Texte und Einstellungen

Alle Auswahldialoge außer den Dateiauswahldialogen akzeptieren die Parameter `dismissible`, `theme`, `texts` und `settings`.

### Einstellung für einen einzelnen Aufruf

```dart
final date = await showDatePicker(
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  dismissible: false,
  theme: PickerTheme(
    primaryColor: Colors.turquoise,
    borderRadius: 16,
  ),
  texts: PickerTexts(
    title: 'Geburtsdatum',
    cancel: 'Abbrechen',
    confirm: 'Auswählen',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### Über das Theme auf die gesamte Seite anwenden

Statt dasselbe Erscheinungsbild und dieselben Spracheinstellungen bei jedem Auswahldialog erneut zu schreiben, kannst du sie in `TutisellaTheme` hinterlegen.

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: 'Abbrechen',
    confirm: 'OK',
  ),
  pickerSettings: PickerSettings(
    language: 'tr',
    dateFormat: .dayMonthYear,
    mondayFirst: true,
    use24HourFormat: true,
  ),
);
```

| Klasse | Wozu dient sie? |
|---|---|
| `PickerTheme` | Farben, Schriftart, Größen, Eckenabrundungen und zusätzliche `styles`-Regeln. |
| `PickerTexts` | Übersetzungen für `title`, `cancel`, `confirm`, `months`, `weekdays` und `messages`. |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`. |

Wenn die Einstellung `language` mit `'tr'` beginnt (oder die HTML-Sprache der Seite Türkisch ist), wird standardmäßig Montag als erster Tag der Woche ausgewählt.

## 7. Server und Client

Auswahldialoge funktionieren nur im Browser. Wenn sie auf dem Server aufgerufen werden, schreiben sie ein Warnprotokoll und geben `null` zurück.

Verwende Auswahldialoge daher nur in Ereignisfunktionen oder im Lebenszyklus des Clients.

## 8. Häufige Fehler

**Ich habe eine Datei ausgewählt, aber `showFilePicker` hat `null` zurückgegeben.**
Die ausgewählte Datei steht möglicherweise nicht in der Liste `allowedExtensions` oder hat das Limit `maxFileSize` überschritten. Außerdem wird `null` zurückgegeben, wenn der Benutzer das Fenster abbricht.

**In meiner benutzerdefinierten Klassenliste werden die Elemente nicht richtig dargestellt.**
Übergib `labelBuilder` in `showItemPicker` oder `showMultiItemPicker`, um anzugeben, welcher Text für jedes Element angezeigt werden soll.

**Ich möchte nicht, dass sich der Auswahldialog schließt, wenn der Benutzer außerhalb klickt.**
Setze `dismissible: false`. So kann der Benutzer den Dialog nur über die Schaltflächen Abbrechen oder Bestätigen schließen.

**Die Uhrzeitauswahl öffnet sich im 12-Stunden-Format.**
Setze `use24HourFormat: true` oder definiere dies für die gesamte Anwendung über `PickerSettings`.

## Zusammenfassung

| Bedarf | Verwenden |
|---|---|
| Farbauswahl | `showColorPicker` |
| Datums- oder Bereichsauswahl | `showDatePicker`, `showDateRangePicker` |
| Datums- und Uhrzeitauswahl | `showDateTimePicker`, `showTimePicker` |
| Dauer- und Zahlenauswahl | `showDurationPicker`, `showNumberPicker` |
| Auswahl aus einer Liste | `showItemPicker`, `showMultiItemPicker` |
| Datei oder Bild vom Gerät lesen | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Alle Auswahldialoge einheitlich formatieren | `pickerTheme`, `pickerTexts`, `pickerSettings` in `TutisellaTheme` |
