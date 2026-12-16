import 'dart:typed_data';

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

class DateTimeRange {
  final DateTime start;
  final DateTime end;
  const DateTimeRange({required this.start, required this.end});
  Duration get duration => end.difference(start);
}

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
