part of '../state/reactive_web.dart';

DateTime _pickerDate(DateTime value) {
  return DateTime(value.year, value.month, value.day);
}

PickerDateFormat get _pickerDateFormat {
  return _pickerContext.setting((e) => e.dateFormat) ??
      PickerDateFormat.yearMonthDay;
}

String get _pickerDatePattern {
  return switch (_pickerDateFormat) {
    PickerDateFormat.yearMonthDay => "YYYY-MM-DD",
    PickerDateFormat.dayMonthYear => "DD.MM.YYYY",
    PickerDateFormat.monthDayYear => "MM/DD/YYYY",
  };
}

String _pickerDateString(DateTime value) {
  final year = value.year.toString().padLeft(4, "0");
  final month = value.month.toString().padLeft(2, "0");
  final day = value.day.toString().padLeft(2, "0");
  return switch (_pickerDateFormat) {
    PickerDateFormat.yearMonthDay => "$year-$month-$day",
    PickerDateFormat.dayMonthYear => "$day.$month.$year",
    PickerDateFormat.monthDayYear => "$month/$day/$year",
  };
}

DateTime? _parsePickerDate(String value) {
  final text = value.trim();
  final parts = text.split(RegExp(r"[-./]"));
  if (parts.length != 3) return null;
  final a = int.tryParse(parts[0]);
  final b = int.tryParse(parts[1]);
  final c = int.tryParse(parts[2]);
  if (a == null || b == null || c == null) return null;
  final (year, month, day) = switch (_pickerDateFormat) {
    PickerDateFormat.yearMonthDay => (a, b, c),
    PickerDateFormat.dayMonthYear => (c, b, a),
    PickerDateFormat.monthDayYear => (c, a, b),
  };
  if (year < 1 ||
      year > 9999 ||
      month < 1 ||
      month > 12 ||
      day < 1 ||
      day > 31) {
    return null;
  }
  final date = DateTime(year, month, day);
  if (_pickerDateString(date) != text) return null;
  return date;
}

List<String> get _pickerMonths {
  for (final texts in _pickerContext.texts.reversed) {
    final months = texts.months;
    if (months != null && months.length == 12) {
      return months;
    }
  }
  return _pickerTurkish
      ? [
          "Ocak",
          "Şubat",
          "Mart",
          "Nisan",
          "Mayıs",
          "Haziran",
          "Temmuz",
          "Ağustos",
          "Eylül",
          "Ekim",
          "Kasım",
          "Aralık",
        ]
      : [
          "January",
          "February",
          "March",
          "April",
          "May",
          "June",
          "July",
          "August",
          "September",
          "October",
          "November",
          "December",
        ];
}

List<String> get _pickerWeekdays {
  List<String>? days;
  for (final texts in _pickerContext.texts.reversed) {
    if (texts.weekdays?.length == 7) {
      days = texts.weekdays;
      break;
    }
  }
  days ??= _pickerTurkish
      ? ["P", "S", "Ç", "P", "C", "C", "P"]
      : ["M", "T", "W", "T", "F", "S", "S"];
  return _pickerMondayFirst ? days : [days.last, ...days.take(6)];
}

String _pickerDateTitle(DateTime date) {
  return _pickerText(
    "{day} {month}",
    "{day} {month}",
    values: {
      "day": date.day,
      "month": _pickerMonths[date.month - 1],
      "year": date.year,
    },
  );
}

Future<DateTime?> _showDatePicker({
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  bool Function(DateTime)? selectableDayPredicate,
  bool dismissible = true,
}) async {
  final result = await _showCalendarPicker(
    initialDate: initialDate ?? DateTime.now(),
    firstDate: firstDate,
    lastDate: lastDate,
    selectableDayPredicate: selectableDayPredicate,
    dismissible: dismissible,
  );
  return result?.start;
}

Future<DateTimeRange?> _showDateRangePicker({
  DateTimeRange? initialDateRange,
  required DateTime firstDate,
  required DateTime lastDate,
  bool dismissible = true,
}) {
  return _showCalendarPicker(
    initialDate: initialDateRange?.start ?? DateTime.now(),
    initialRange: initialDateRange,
    firstDate: firstDate,
    lastDate: lastDate,
    range: true,
    dismissible: dismissible,
  );
}

Future<DateTimeRange?> _showCalendarPicker({
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTimeRange? initialRange,
  bool Function(DateTime)? selectableDayPredicate,
  bool range = false,
  bool dismissible = true,
}) async {
  final first = _pickerDate(firstDate);
  final last = _pickerDate(lastDate);
  if (last.isBefore(first) || first.year < 1 || last.year > 9999) {
    log.warning("Geçersiz tarih aralığı.", sender: "PICKER");
    return null;
  }
  bool allowed(DateTime date) {
    return !date.isBefore(first) &&
        !date.isAfter(last) &&
        (selectableDayPredicate?.call(date) ?? true);
  }

  final today = _pickerDate(DateTime.now());
  var initial = _pickerDate(initialDate);
  if (initial.isBefore(first)) initial = first;
  if (initial.isAfter(last)) initial = last;
  DateTime? start = range && initialRange == null
      ? null
      : allowed(initial)
      ? initial
      : null;
  DateTime? end = initialRange == null
      ? range
            ? null
            : start
      : _pickerDate(initialRange.end);
  if (end != null && (!allowed(end) || start == null || end.isBefore(start))) {
    end = null;
  }
  var month = DateTime(initial.year, initial.month);
  var yearPage = (initial.year - first.year) ~/ 24;
  bool inputMode = false;
  bool yearMode = false;
  final title = range
      ? _pickerText("Select dates", "Tarih aralığı seç")
      : _pickerText("Select date", "Tarih seç");
  return _showPicker<DateTimeRange>(
    title: title,
    dismissible: dismissible,
    fullScreen: range,
    builder: (panel, close) {
      final content = _pickerElement("div");
      if (range) {
        content.style.cssText = "max-width:440px;margin:0 auto;";
      }
      panel.appendChild(content);
      late void Function() draw;
      void choose(DateTime date) {
        if (!allowed(date)) return;
        if (!range) {
          start = date;
          end = date;
        } else if (start == null || end != null || date.isBefore(start!)) {
          start = date;
          end = null;
        } else {
          end = date;
        }
        draw();
      }

      draw = () {
        content.textContent = "";
        content.appendChild(
          _pickerElement("div", text: title, className: "tp-label"),
        );
        final header = _pickerElement("div", className: "tp-between");
        final headline = start == null
            ? _pickerText("Select", "Seç")
            : _pickerDateTitle(start!);
        header.appendChild(
          _pickerElement(
            "div",
            text: range && end != null
                ? _pickerText(
                    "{start} - {end}",
                    "{start} - {end}",
                    values: {"start": headline, "end": _pickerDateTitle(end!)},
                  )
                : headline,
            className: "tp-headline",
          ),
        );
        header.appendChild(
          _pickerButton(
            inputMode ? "▦" : "✎",
            () {
              inputMode = !inputMode;
              yearMode = false;
              draw();
            },
            label: inputMode
                ? _pickerText("Calendar", "Takvim")
                : _pickerText("Enter date", "Tarih gir"),
          ),
        );
        content.appendChild(header);
        final error = _pickerError();
        web.HTMLInputElement? startInput;
        web.HTMLInputElement? endInput;
        if (inputMode) {
          startInput = _pickerInput(
            value: start == null ? "" : _pickerDateString(start!),
            label: _pickerText("Start date", "Başlangıç tarihi"),
          );
          startInput.placeholder = _pickerDatePattern;
          content.appendChild(
            _pickerField(
              _pickerText(
                "Date ({format})",
                "Tarih ({format})",
                values: {"format": _pickerDatePattern},
              ),
              startInput,
            ),
          );
          if (range) {
            endInput = _pickerInput(
              value: end == null ? "" : _pickerDateString(end!),
              label: _pickerText("End date", "Bitiş tarihi"),
            );
            endInput.placeholder = _pickerDatePattern;
            content.appendChild(
              _pickerField(_pickerText("End date", "Bitiş tarihi"), endInput),
            );
          }
        } else {
          final navigation = _pickerElement("div", className: "tp-between");
          navigation.style.setProperty("margin", "16px 0 8px");
          navigation.appendChild(
            _pickerButton(
              yearMode
                  ? _pickerText("Select year", "Yıl seç")
                  : _pickerText(
                      "{month} {year} ▾",
                      "{month} {year} ▾",
                      values: {
                        "month": _pickerMonths[month.month - 1],
                        "year": month.year,
                      },
                    ),
              () {
                yearMode = !yearMode;
                yearPage = (month.year - first.year) ~/ 24;
                draw();
              },
            ),
          );
          final arrows = _pickerElement("div", className: "tp-row");
          final previous = DateTime(month.year, month.month - 1);
          final next = DateTime(month.year, month.month + 1);
          final lastMonth = DateTime(last.year, last.month);
          final firstMonth = DateTime(first.year, first.month);
          arrows.appendChild(
            _pickerButton(
              "‹",
              () {
                if (yearMode) {
                  yearPage--;
                } else {
                  month = previous;
                }
                draw();
              },
              disabled: yearMode
                  ? yearPage == 0
                  : previous.isBefore(firstMonth),
              label: _pickerText("Previous", "Önceki"),
            ),
          );
          arrows.appendChild(
            _pickerButton(
              "›",
              () {
                if (yearMode) {
                  yearPage++;
                } else {
                  month = next;
                }
                draw();
              },
              disabled: yearMode
                  ? first.year + (yearPage + 1) * 24 > last.year
                  : next.isAfter(lastMonth),
              label: _pickerText("Next", "Sonraki"),
            ),
          );
          navigation.appendChild(arrows);
          content.appendChild(navigation);
          if (yearMode) {
            final years = _pickerElement("div", className: "tp-years");
            final from = first.year + yearPage * 24;
            final to = math.min(from + 23, last.year);
            for (int year = from; year <= to; year++) {
              final value = year;
              years.appendChild(
                _pickerButton("$value", () {
                  month = DateTime(value, month.month);
                  if (month.isBefore(firstMonth)) month = firstMonth;
                  if (month.isAfter(lastMonth)) month = lastMonth;
                  yearMode = false;
                  draw();
                }, className: value == month.year ? "tp-selected" : ""),
              );
            }
            content.appendChild(years);
          } else {
            final grid = _pickerElement("div", className: "tp-grid");
            final weekdays = _pickerWeekdays;
            final mondayFirst = _pickerMondayFirst;
            for (final day in weekdays) {
              grid.appendChild(
                _pickerElement("span", text: day, className: "tp-weekday"),
              );
            }
            final offset = mondayFirst ? month.weekday - 1 : month.weekday % 7;
            final days = DateTime(month.year, month.month + 1, 0).day;
            for (int i = 0; i < 42; i++) {
              final day = i - offset + 1;
              if (day < 1 || day > days) {
                grid.appendChild(_pickerElement("span"));
                continue;
              }
              final date = DateTime(month.year, month.month, day);
              final selected = date == start || date == end;
              final inside =
                  range &&
                  start != null &&
                  end != null &&
                  date.isAfter(start!) &&
                  date.isBefore(end!);
              final button = _pickerButton(
                "$day",
                () => choose(date),
                className: [
                  "tp-day",
                  if (selected) "tp-selected",
                  if (!selected && date == today) "tp-today",
                  if (inside) "tp-in-range",
                ].join(" "),
                disabled: !allowed(date),
                label: _pickerDateString(date),
              );
              button.setAttribute("aria-pressed", "$selected");
              grid.appendChild(button);
            }
            content.appendChild(grid);
          }
        }
        content.appendChild(error);
        content.appendChild(
          _pickerActions(() => close(null), () {
            final a = inputMode ? _parsePickerDate(startInput!.value) : start;
            final b = range
                ? inputMode
                      ? _parsePickerDate(endInput!.value)
                      : end
                : a;
            if (a == null ||
                b == null ||
                !allowed(a) ||
                !allowed(b) ||
                b.isBefore(a)) {
              error.textContent = _pickerText(
                "Enter a valid date.",
                "Geçerli bir tarih seç.",
              );
              return;
            }
            close(DateTimeRange(start: a, end: b));
          }, confirmText: range ? _pickerText("Save", "Kaydet") : null),
        );
      };
      draw();
    },
  );
}

Future<DateTime?> _showDateTimePicker({
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  bool use24HourFormat = true,
  bool dismissible = true,
}) async {
  final initial = initialDate ?? DateTime.now();
  final date = await showDatePicker(
    initialDate: initial,
    firstDate: firstDate,
    lastDate: lastDate,
    dismissible: dismissible,
  );
  if (date == null) return null;
  final time = await showTimePicker(
    initialTime: TimeOfDay(hour: initial.hour, minute: initial.minute),
    use24HourFormat: use24HourFormat,
    dismissible: dismissible,
  );
  if (time == null) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}
