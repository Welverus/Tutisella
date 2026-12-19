part of '../state/reactive_web.dart';

/// [🇬🇧] Opens an interactive color picker dialog and returns the selected [Color].
///
/// [🇹🇷] Etkileşimli renk seçici penceresini açar ve seçilen [Color] değerini döndürür.
///
/// [🇮🇳] इंटरैक्टिव रंग चयन डायलॉग खोलता है और चुना गया [Color] लौटाता है।
///
/// Example:
/// ```dart
/// final color = await showColorPicker(initialColor: Colors.turquoise);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<Color?> showColorPicker({
  Color? initialColor,
  bool enableAlpha = true,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<Color>(
  () => _showColorPicker(
    initialColor: initialColor,
    enableAlpha: enableAlpha,
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a calendar date picker dialog and returns the chosen [DateTime].
///
/// [🇹🇷] Takvim tarih seçici penceresini açar ve seçilen [DateTime] değerini döndürür.
///
/// [🇮🇳] कैलेंडर दिनांक चयन डायलॉग खोलता है और चुना गया [DateTime] लौटाता है।
///
/// Example:
/// ```dart
/// final date = await showDatePicker(
///   firstDate: DateTime(2020),
///   lastDate: DateTime(2030),
/// );
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<DateTime?> showDatePicker({
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  bool Function(DateTime)? selectableDayPredicate,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<DateTime>(
  () => _showDatePicker(
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    selectableDayPredicate: selectableDayPredicate,
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a date range picker dialog and returns a [DateTimeRange].
///
/// [🇹🇷] Tarih aralığı seçici penceresini açar ve bir [DateTimeRange] döndürür.
///
/// [🇮🇳] दिनांक सीमा चयन डायलॉग खोलता है और [DateTimeRange] लौटाता है।
///
/// Example:
/// ```dart
/// final range = await showDateRangePicker(
///   firstDate: DateTime(2020),
///   lastDate: DateTime(2030),
/// );
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<DateTimeRange?> showDateRangePicker({
  DateTimeRange? initialDateRange,
  required DateTime firstDate,
  required DateTime lastDate,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<DateTimeRange>(
  () => _showDateRangePicker(
    initialDateRange: initialDateRange,
    firstDate: firstDate,
    lastDate: lastDate,
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a combined date and time picker dialog and returns the chosen [DateTime].
///
/// [🇹🇷] Tarih ve saat seçici penceresini açar ve seçilen [DateTime] değerini döndürür.
///
/// [🇮🇳] दिनांक और समय चयन डायलॉग खोलता है और चुना गया [DateTime] लौटाता है।
///
/// Example:
/// ```dart
/// final dt = await showDateTimePicker(
///   firstDate: DateTime(2020),
///   lastDate: DateTime(2030),
/// );
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<DateTime?> showDateTimePicker({
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  bool? use24HourFormat,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<DateTime>(
  () => _showDateTimePicker(
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    use24HourFormat: _picker24Hour(use24HourFormat),
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a clock time picker dialog and returns the selected [TimeOfDay].
///
/// [🇹🇷] Saat seçici penceresini açar ve seçilen [TimeOfDay] değerini döndürür.
///
/// [🇮🇳] समय चयन डायलॉग खोलता है और चुना गया [TimeOfDay] लौटाता है।
///
/// Example:
/// ```dart
/// final time = await showTimePicker();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<TimeOfDay?> showTimePicker({
  TimeOfDay? initialTime,
  bool? use24HourFormat,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<TimeOfDay>(
  () => _showTimePicker(
    initialTime: initialTime,
    use24HourFormat: _picker24Hour(use24HourFormat),
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a duration picker dialog and returns the chosen [Duration].
///
/// [🇹🇷] Süre seçici penceresini açar ve seçilen [Duration] değerini döndürür.
///
/// [🇮🇳] अवधि चयन डायलॉग खोलता है और चुनी गई [Duration] लौटाता है।
///
/// Example:
/// ```dart
/// final duration = await showDurationPicker();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<Duration?> showDurationPicker({
  Duration initialDuration = Duration.zero,
  int maxHours = 999,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<Duration>(
  () => _showDurationPicker(
    initialDuration: initialDuration,
    maxHours: maxHours,
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a numeric stepper dialog and returns the chosen [num].
///
/// [🇹🇷] Sayı seçici penceresini açar ve seçilen [num] değerini döndürür.
///
/// [🇮🇳] संख्या चयन डायलॉग खोलता है और चुना गया [num] लौटाता है।
///
/// Example:
/// ```dart
/// final count = await showNumberPicker(min: 1, max: 10);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<num?> showNumberPicker({
  num initialValue = 0,
  num? min,
  num? max,
  num step = 1,
  String? title,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<num>(
  () => _showNumberPicker(
    initialValue: initialValue,
    min: min,
    max: max,
    step: step,
    title: title,
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a single-choice item list picker dialog and returns the selected item.
///
/// [🇹🇷] Tekli öğe seçici penceresini açar ve seçilen öğeyi döndürür.
///
/// [🇮🇳] एकल आइटम चयन डायलॉग खोलता है और चुना गया आइटम लौटाता है।
///
/// Example:
/// ```dart
/// final item = await showItemPicker(items: ["Red", "Blue"]);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<T?> showItemPicker<T extends Object>({
  required List<T> items,
  T? initialValue,
  String Function(T)? labelBuilder,
  String? title,
  bool searchable = false,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<T>(
  () => _showItemPicker<T>(
    items: items,
    initialValue: initialValue,
    labelBuilder: labelBuilder,
    title: title,
    searchable: searchable,
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
/// [🇬🇧] Opens a multi-select list picker dialog and returns the chosen items.
///
/// [🇹🇷] Çoklu öğe seçici penceresini açar ve seçilen öğe listesini döndürür.
///
/// [🇮🇳] बहु-चयन सूची डायलॉग खोलता है और चुने गए आइटम लौटाता है।
///
/// Example:
/// ```dart
/// final tags = await showMultiItemPicker(items: ["Dart", "Web"]);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<List<T>?> showMultiItemPicker<T extends Object>({
  required List<T> items,
  List<T> initialValues = const [],
  String Function(T)? labelBuilder,
  String? title,
  bool searchable = false,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _withPicker<List<T>>(
  () => _showMultiItemPicker<T>(
    items: items,
    initialValues: initialValues,
    labelBuilder: labelBuilder,
    title: title,
    searchable: searchable,
    dismissible: _pickerDismissible(dismissible),
  ),
  theme: theme,
  texts: texts,
  settings: settings,
);
