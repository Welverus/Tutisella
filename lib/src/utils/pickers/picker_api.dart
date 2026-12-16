part of '../state/reactive_web.dart';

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
