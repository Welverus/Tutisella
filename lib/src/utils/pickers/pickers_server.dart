import '../../decoration.dart';
import '../helpers/print.dart' as log;
import 'picker_types.dart';
import 'picker_options.dart';

Future<T?> _unavailable<T>() async {
  log.warning(
    "Seçiciler yalnızca tarayıcıda kullanılabilir.",
    sender: "PICKER",
  );
  return null;
}

Future<Color?> showColorPicker({
  Color? initialColor,
  bool enableAlpha = true,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _unavailable<Color>();
Future<DateTime?> showDatePicker({
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  bool Function(DateTime)? selectableDayPredicate,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _unavailable<DateTime>();
Future<DateTimeRange?> showDateRangePicker({
  DateTimeRange? initialDateRange,
  required DateTime firstDate,
  required DateTime lastDate,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _unavailable<DateTimeRange>();
Future<DateTime?> showDateTimePicker({
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  bool? use24HourFormat,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _unavailable<DateTime>();
Future<TimeOfDay?> showTimePicker({
  TimeOfDay? initialTime,
  bool? use24HourFormat,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _unavailable<TimeOfDay>();
Future<Duration?> showDurationPicker({
  Duration initialDuration = Duration.zero,
  int maxHours = 999,
  bool? dismissible,
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) => _unavailable<Duration>();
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
}) => _unavailable<num>();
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
}) => _unavailable<T>();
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
}) => _unavailable<List<T>>();
Future<PickedFile?> showFilePicker({
  List<String> allowedExtensions = const [],
  int? maxFileSize,
}) => _unavailable<PickedFile>();
Future<List<PickedFile>?> showFilesPicker({
  List<String> allowedExtensions = const [],
  int? maxFileSize,
  int maxFiles = 20,
}) => _unavailable<List<PickedFile>>();
Future<PickedFile?> showImagePicker({int? maxFileSize}) =>
    _unavailable<PickedFile>();
