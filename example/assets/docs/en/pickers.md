# Pickers

You don't need to design a dialog from scratch to get a color, date, time, duration, number, list selection, or file from the user. Tutisella! provides ready-to-use pickers for all of these selections, each opened with a single function call.

Every picker returns a `Future`. When the user confirms a selection, the selected value is returned; if they cancel or close the dialog, `null` is returned.

## 1. Picker list

| Category | Function | Return type |
|---|---|---|
| Color | `showColorPicker` | `Color?` |
| Date | `showDatePicker` | `DateTime?` |
| Date range | `showDateRangePicker` | `DateTimeRange?` |
| Date and time | `showDateTimePicker` | `DateTime?` |
| Time | `showTimePicker` | `TimeOfDay?` |
| Duration | `showDurationPicker` | `Duration?` |
| Number | `showNumberPicker` | `num?` |
| Single item | `showItemPicker<T>` | `T?` |
| Multiple items | `showMultiItemPicker<T>` | `List<T>?` |
| Single file | `showFilePicker` | `PickedFile?` |
| Multiple files | `showFilesPicker` | `List<PickedFile>?` |
| Image | `showImagePicker` | `PickedFile?` |

> All pickers are awaited with `await`. Therefore, you must call them inside an `async` event function.

## 2. Color picker

`showColorPicker` lets the user choose a color from a color palette or color channels.

```dart
.button(
  text: 'Pick Color',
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

| Parameter | Default | Description |
|---|---|---|
| `initialColor` | `null` | Initial color. |
| `enableAlpha` | `true` | Shows the opacity (alpha) control. |

## 3. Date, date range, and time pickers

### Date picker

`firstDate` and `lastDate` are required. They limit the selectable date range.

```dart
final date = await showDatePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

You can use `selectableDayPredicate` to disable specific days. For example, to disable weekends:

```dart
final workDay = await showDatePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  selectableDayPredicate: (day) {
    return day.weekday != DateTime.saturday && day.weekday != DateTime.sunday;
  },
);
```

### Date range picker

`showDateRangePicker` is used to select a range between two dates. The return value is of type `DateTimeRange`.

```dart
final range = await showDateRangePicker(
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
);
if (range != null) {
  print('${range.start} - ${range.end}');
  print('Total days: ${range.duration.inDays}');
}
```

### Date and time picker

`showDateTimePicker` is used to get both the day and time in a single dialog.

```dart
final dateTime = await showDateTimePicker(
  initialDate: DateTime.now(),
  firstDate: DateTime(2025),
  lastDate: DateTime(2027),
  use24HourFormat: true,
);
```

### Time picker

`showTimePicker` is used to get only the hour and minute. The return value is of type `TimeOfDay`.

```dart
final time = await showTimePicker(
  initialTime: TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
if (time != null) {
  print(time.format());
}
```

With `TimeOfDay`, you can access the hour (`hour`), minute (`minute`), total minutes (`totalMinutes`), and formatted string (`format(use24HourFormat: true)`). `TimeOfDay.now()` returns the current time.

## 4. Duration, number, and list pickers

### Duration picker

`showDurationPicker` is used to get a duration in hours, minutes, or seconds.

```dart
final duration = await showDurationPicker(
  initialDuration: Duration(minutes: 15),
  maxHours: 24,
);
```

### Number picker

`showNumberPicker` is used to select a number within a specific range and step.

```dart
final count = await showNumberPicker(
  title: 'Select Quantity',
  initialValue: 1,
  min: 1,
  max: 20,
  step: 1,
);
```

### Single and multiple item pickers

`showItemPicker` is used to select a single item from any list, and `showMultiItemPicker` is used to select multiple items.

```dart
final city = await showItemPicker<String>(
  title: 'Select City',
  items: ['Istanbul', 'Ankara', 'Izmir', 'Bursa'],
  initialValue: 'Istanbul',
  searchable: true,
);
```

If you use your own classes in the list, you can specify how they appear on screen using `labelBuilder`.

```dart
final selectedTags = await showMultiItemPicker<String>(
  title: 'Tags',
  items: ['Dart', 'Web', 'Server', 'Game'],
  initialValues: ['Dart'],
  searchable: true,
  labelBuilder: (item) => '#$item',
);
```

When `searchable: true` is passed, a search box appears above the list.

## 5. File and image pickers

There are three functions to pick files from the browser. They return the selected file directly as `PickedFile` objects that can be read into memory.

```dart
final file = await showFilePicker(
  allowedExtensions: ['pdf', 'txt'],
  maxFileSize: 5 * 1024 * 1024,
);
if (file != null) {
  final bytes = await file.readBytes();
  print('${file.name} (${bytes.length} bytes)');
}
```

`showFilesPicker` is used to select multiple files.

```dart
final files = await showFilesPicker(
  allowedExtensions: ['png', 'jpg'],
  maxFiles: 5,
  maxFileSize: 2 * 1024 * 1024,
);
```

`showImagePicker` is available to accept only image files.

```dart
final image = await showImagePicker(
  maxFileSize: 4 * 1024 * 1024,
);
```

### PickedFile properties

| Member | Type | Description |
|---|---|---|
| `name` | `String` | Name of the file. |
| `mimeType` | `String` | File type reported by the browser. |
| `size` | `int` | File size in bytes. |
| `extension` | `String` | File extension (lowercase). |
| `readBytes()` | `Future<Uint8List>` | Reads the file contents as a byte array. |

> `showFilePicker`, `showFilesPicker`, and `showImagePicker` only read the file from the user's device. To upload to the server, use the `pickFile` function in the [File Upload](/docs/file-upload) section.

If the file extension is not in the allowed list, its size exceeds the `maxFileSize` limit, or more than `maxFiles` files are selected, a warning log is written and the result returns `null`.

## 6. Customization: Theme, texts, and settings

All pickers except the file pickers accept the `dismissible`, `theme`, `texts`, and `settings` parameters.

### Per-call configuration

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
    title: 'Date of Birth',
    cancel: 'Cancel',
    confirm: 'Select',
  ),
  settings: PickerSettings(
    language: 'tr',
    mondayFirst: true,
  ),
);
```

### Applying across the entire page with a theme

Instead of rewriting the same appearance and language settings in every picker, you can place them inside `TutisellaTheme`.

```dart
final appTheme = TutisellaTheme(
  pickerTheme: PickerTheme(
    primaryColor: Colors.turquoise,
    backgroundColor: Color(0x141414),
    textColor: Color(0xFAFAFA),
  ),
  pickerTexts: PickerTexts(
    cancel: 'Cancel',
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

| Class | What does it do? |
|---|---|
| `PickerTheme` | Colors, font, sizes, border radii, and extra `styles` rules. |
| `PickerTexts` | Translations for `title`, `cancel`, `confirm`, `months`, `weekdays`, and `messages`. |
| `PickerSettings` | `language`, `dateFormat`, `mondayFirst`, `use24HourFormat`, `dismissible`. |

If the `language` setting starts with `'tr'` (or the page's HTML language is Turkish), Monday is selected as the first day of the week by default.

## 7. Server and client

Pickers only work in the browser. When called on the server, they log a warning and return `null`.

Therefore, only use pickers inside event functions or the client lifecycle.

## 8. Common mistakes

**I picked a file, but `showFilePicker` returned `null`.**
The selected file might not be in the `allowedExtensions` list or might have exceeded the `maxFileSize` limit. It also returns `null` when the user cancels the dialog.

**Items in my custom class list aren't displayed properly.**
Pass `labelBuilder` to `showItemPicker` or `showMultiItemPicker` to specify what text should be displayed for each item.

**I don't want the picker to close when the user clicks outside.**
Pass `dismissible: false`. That way, the user can only close it with the Cancel or Confirm buttons.

**The time picker opens in 12-hour format.**
Pass `use24HourFormat: true` or define it for the entire app via `PickerSettings`.

## Summary

| Need | Use |
|---|---|
| Color selection | `showColorPicker` |
| Date or range selection | `showDatePicker`, `showDateRangePicker` |
| Date and time selection | `showDateTimePicker`, `showTimePicker` |
| Duration and number selection | `showDurationPicker`, `showNumberPicker` |
| Selecting from a list | `showItemPicker`, `showMultiItemPicker` |
| Reading a file or image from the device | `showFilePicker`, `showFilesPicker`, `showImagePicker` |
| Styling all pickers consistently | `pickerTheme`, `pickerTexts`, `pickerSettings` inside `TutisellaTheme` |