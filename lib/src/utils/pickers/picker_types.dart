import 'dart:typed_data';

/// [🇬🇧] Represents an hour-and-minute time value returned by [showTimePicker].
///
/// [🇹🇷] [showTimePicker] tarafından döndürülen saat ve dakika değerini temsil eder.
///
/// [🇮🇳] [showTimePicker] द्वारा लौटाए गए घंटे और मिनट के समय मान को दर्शाता है।
///
/// Example:
/// ```dart
/// const time = TimeOfDay(hour: 14, minute: 30);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class TimeOfDay {
  final int hour;
  final int minute;
  const TimeOfDay({required this.hour, required this.minute})
    : assert(hour >= 0 && hour < 24),
      assert(minute >= 0 && minute < 60);
  factory TimeOfDay.now() {
    final now = DateTime.now();
    return TimeOfDay(hour: now.hour, minute: now.minute);
  }
  int get hourOfPeriod => hour % 12 == 0 ? 12 : hour % 12;
  bool get isPM => hour >= 12;
  int get totalMinutes => hour * 60 + minute;
  String format({bool use24HourFormat = true}) {
    final minutes = minute.toString().padLeft(2, "0");
    if (use24HourFormat) {
      return "${hour.toString().padLeft(2, "0")}:$minutes";
    }
    return "$hourOfPeriod:$minutes ${isPM ? "PM" : "AM"}";
  }

  @override
  String toString() => format();
  @override
  bool operator ==(Object other) =>
      other is TimeOfDay && hour == other.hour && minute == other.minute;
  @override
  int get hashCode => Object.hash(hour, minute);
}

/// [🇬🇧] Represents a start and end date span returned by [showDateRangePicker].
///
/// [🇹🇷] [showDateRangePicker] tarafından döndürülen başlangıç ve bitiş tarih aralığını temsil eder.
///
/// [🇮🇳] [showDateRangePicker] द्वारा लौटाई गई प्रारंभ और समाप्ति दिनांक सीमा को दर्शाता है।
///
/// Example:
/// ```dart
/// final range = DateTimeRange(start: DateTime(2026, 1, 1), end: DateTime(2026, 1, 7));
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class DateTimeRange {
  final DateTime start;
  final DateTime end;
  const DateTimeRange({required this.start, required this.end});
  Duration get duration => end.difference(start);
}

/// [🇬🇧] Represents a browser-selected file with metadata and byte reader.
///
/// [🇹🇷] Tarayıcıdan seçilen dosyanın üst verilerini ve bayt okuyucusunu temsil eder.
///
/// [🇮🇳] मेटाडेटा और बाइट रीडर के साथ ब्राउज़र से चुनी गई फ़ाइल को दर्शाता है।
///
/// Example:
/// ```dart
/// final bytes = await pickedFile.readBytes();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class PickedFile {
  final String name;
  final String mimeType;
  final int size;
  final Future<Uint8List> Function() _reader;
  PickedFile({
    required this.name,
    required this.mimeType,
    required this.size,
    required this._reader,
  });
  String get extension {
    final index = name.lastIndexOf(".");
    return index <= 0 ? "" : name.substring(index + 1).toLowerCase();
  }

  Future<Uint8List> readBytes() => _reader();
}
