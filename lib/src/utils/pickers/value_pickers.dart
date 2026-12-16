part of '../state/reactive_web.dart';

Future<num?> _showNumberPicker({
  num initialValue = 0,
  num? min,
  num? max,
  num step = 1,
  String? title,
  bool dismissible = true,
}) {
  if (!initialValue.isFinite ||
      !step.isFinite ||
      step <= 0 ||
      (min != null && !min.isFinite) ||
      (max != null && !max.isFinite) ||
      (min != null && max != null && min > max)) {
    return Future.value(null);
  }
  final initial = initialValue.clamp(
    min ?? double.negativeInfinity,
    max ?? double.infinity,
  );
  final label = title ?? _pickerText("Select number", "Sayı seç");
  return _showPicker<num>(
    title: label,
    width: 328,
    dismissible: dismissible,
    builder: (panel, close) {
      panel.appendChild(
        _pickerElement("div", text: label, className: "tp-title"),
      );
      final input = _pickerInput(
        type: "number",
        value: "$initial",
        min: min?.toString(),
        max: max?.toString(),
        step: "$step",
        label: label,
      );
      final row = _pickerElement("div", className: "tp-row");
      final error = _pickerError();
      void change(bool increase) {
        try {
          if (increase) {
            input.stepUp();
          } else {
            input.stepDown();
          }
          error.textContent = "";
        } catch (_) {}
      }

      row.appendChild(_pickerButton("−", () => change(false)));
      row.appendChild(input);
      row.appendChild(_pickerButton("+", () => change(true)));
      panel.appendChild(row);
      panel.appendChild(error);
      panel.appendChild(
        _pickerActions(() => close(null), () {
          final value = num.tryParse(input.value);
          if (value == null || !value.isFinite || !input.checkValidity()) {
            error.textContent = _pickerText(
              "Enter a valid number.",
              "Geçerli bir sayı gir.",
            );
            return;
          }
          close(value);
        }),
      );
    },
  );
}

Future<Duration?> _showDurationPicker({
  Duration initialDuration = Duration.zero,
  int maxHours = 999,
  bool dismissible = true,
}) {
  if (maxHours < 0 ||
      initialDuration.isNegative ||
      initialDuration.inHours > maxHours) {
    return Future.value(null);
  }
  final title = _pickerText("Select duration", "Süre seç");
  return _showPicker<Duration>(
    title: title,
    dismissible: dismissible,
    builder: (panel, close) {
      panel.appendChild(
        _pickerElement("div", text: title, className: "tp-title"),
      );
      final hours = _pickerInput(
        type: "number",
        value: "${initialDuration.inHours}",
        min: "0",
        max: "$maxHours",
        step: "1",
      );
      final minutes = _pickerInput(
        type: "number",
        value: "${initialDuration.inMinutes % 60}",
        min: "0",
        max: "59",
        step: "1",
      );
      final seconds = _pickerInput(
        type: "number",
        value: "${initialDuration.inSeconds % 60}",
        min: "0",
        max: "59",
        step: "1",
      );
      final row = _pickerElement("div", className: "tp-row");
      final fields = [
        _pickerField(_pickerText("Hours", "Saat"), hours),
        _pickerField(_pickerText("Minutes", "Dakika"), minutes),
        _pickerField(_pickerText("Seconds", "Saniye"), seconds),
      ];
      for (final field in fields) {
        field.style.setProperty("flex", "1");
        row.appendChild(field);
      }
      panel.appendChild(row);
      final error = _pickerError();
      panel.appendChild(error);
      panel.appendChild(
        _pickerActions(() => close(null), () {
          final h = int.tryParse(hours.value);
          final m = int.tryParse(minutes.value);
          final s = int.tryParse(seconds.value);
          if (h == null ||
              m == null ||
              s == null ||
              !hours.checkValidity() ||
              !minutes.checkValidity() ||
              !seconds.checkValidity()) {
            error.textContent = _pickerText(
              "Enter a valid duration.",
              "Geçerli bir süre gir.",
            );
            return;
          }
          close(Duration(hours: h, minutes: m, seconds: s));
        }),
      );
    },
  );
}

Future<T?> _showItemPicker<T extends Object>({
  required List<T> items,
  T? initialValue,
  String Function(T)? labelBuilder,
  String? title,
  bool searchable = false,
  bool dismissible = true,
}) {
  final values = List<T>.of(items);
  T? selected = values.contains(initialValue) ? initialValue : null;
  final label = title ?? _pickerText("Select item", "Öğe seç");
  return _showPicker<T>(
    title: label,
    dismissible: dismissible,
    builder: (panel, close) {
      panel.appendChild(
        _pickerElement("div", text: label, className: "tp-title"),
      );
      final search = _pickerInput(label: _pickerText("Search", "Ara"));
      if (searchable) {
        search.placeholder = _pickerText("Search", "Ara");
        panel.appendChild(search);
      }
      final list = _pickerElement("div", className: "tp-list");
      final error = _pickerError();
      void draw() {
        list.textContent = "";
        final query = search.value.toLowerCase();
        for (final item in values) {
          final text = labelBuilder?.call(item) ?? item.toString();
          if (!text.toLowerCase().contains(query)) continue;
          final button = _pickerButton(
            "${selected == item ? "●" : "○"}  $text",
            () {
              selected = item;
              error.textContent = "";
              draw();
            },
            className: selected == item ? "tp-selected" : "",
          );
          button.setAttribute("aria-pressed", "${selected == item}");
          list.appendChild(button);
        }
      }

      search.addEventListener(
        "input",
        _pickerEvent((event) {
          draw();
        }),
      );
      panel.appendChild(list);
      panel.appendChild(error);
      panel.appendChild(
        _pickerActions(() => close(null), () {
          if (selected == null) {
            error.textContent = _pickerText("Select an item.", "Bir öğe seç.");
            return;
          }
          close(selected);
        }),
      );
      draw();
    },
  );
}

Future<List<T>?> _showMultiItemPicker<T extends Object>({
  required List<T> items,
  List<T> initialValues = const [],
  String Function(T)? labelBuilder,
  String? title,
  bool searchable = false,
  bool dismissible = true,
}) {
  final values = List<T>.of(items);
  final selected = initialValues.where(values.contains).toSet();
  final label = title ?? _pickerText("Select items", "Öğeleri seç");
  return _showPicker<List<T>>(
    title: label,
    dismissible: dismissible,
    builder: (panel, close) {
      panel.appendChild(
        _pickerElement("div", text: label, className: "tp-title"),
      );
      final search = _pickerInput(label: _pickerText("Search", "Ara"));
      if (searchable) {
        search.placeholder = _pickerText("Search", "Ara");
        panel.appendChild(search);
      }
      final count = _pickerElement("div", className: "tp-label");
      panel.appendChild(count);
      final list = _pickerElement("div", className: "tp-list");
      void draw() {
        list.textContent = "";
        count.textContent = _pickerText(
          "{count} selected",
          "{count} seçildi",
          values: {"count": selected.length},
        );
        final query = search.value.toLowerCase();
        for (final item in values) {
          final text = labelBuilder?.call(item) ?? item.toString();
          if (!text.toLowerCase().contains(query)) continue;
          final row = _pickerElement("label", className: "tp-row");
          row.style.cssText = "min-height:48px;padding:8px;cursor:pointer;";
          final input = _pickerInput(type: "checkbox", label: text);
          input.checked = selected.contains(item);
          input.addEventListener(
            "change",
            _pickerEvent((event) {
              if (input.checked) {
                selected.add(item);
              } else {
                selected.remove(item);
              }
              count.textContent = _pickerText(
                "{count} selected",
                "{count} seçildi",
                values: {"count": selected.length},
              );
            }),
          );
          row.appendChild(input);
          row.appendChild(_pickerElement("span", text: text));
          list.appendChild(row);
        }
      }

      search.addEventListener(
        "input",
        ((web.Event event) {
          draw();
        }).toJS,
      );
      panel.appendChild(list);
      panel.appendChild(
        _pickerActions(() => close(null), () {
          close(values.where(selected.contains).toSet().toList());
        }),
      );
      draw();
    },
  );
}
