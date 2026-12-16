part of '../state/reactive_web.dart';

Future<Color?> _showColorPicker({
  Color? initialColor,
  bool enableAlpha = true,
  bool dismissible = true,
}) {
  final initial = initialColor ?? Color.fromHex("#6750A4");
  final channels = [
    initial.red ?? 103,
    initial.green ?? 80,
    initial.blue ?? 164,
    enableAlpha ? initial.alpha ?? 255 : 255,
  ];
  Color color() {
    return Color.rgba(channels[0], channels[1], channels[2], channels[3] / 255);
  }

  final title = _pickerText("Select color", "Renk seç");
  return _showPicker<Color>(
    title: title,
    dismissible: dismissible,
    builder: (panel, close) {
      panel.appendChild(
        _pickerElement("div", text: title, className: "tp-title"),
      );
      final preview = _pickerElement("div", className: "tp-color-preview");
      preview.style.cssText = """
height:72px;
border-radius:16px;
border:1px solid var(--tp-outline);
overflow:hidden;
background:repeating-conic-gradient(
  var(--tp-checker-light, #DDD) 0% 25%,
  var(--tp-checker-dark, #AAA) 0% 50%
) 0 0 / 16px 16px;
""";
      final sample = _pickerElement("div");
      sample.style.cssText = "width:100%;height:100%;";
      preview.appendChild(sample);
      panel.appendChild(preview);
      final hex = _pickerInput(
        value: color().toHex(includeAlpha: enableAlpha) ?? "",
        label: "HEX",
      );
      panel.appendChild(_pickerField("HEX", hex));
      final error = _pickerError();
      final sliders = <web.HTMLInputElement>[];
      final labels = <web.HTMLElement>[];
      void update({bool updateHex = true}) {
        sample.style.setProperty("background", color().toCss());
        if (updateHex) {
          hex.value = color().toHex(includeAlpha: enableAlpha) ?? "";
        }
        for (int i = 0; i < sliders.length; i++) {
          sliders[i].value = "${channels[i]}";
          labels[i].textContent = "${channels[i]}";
        }
      }

      bool readHex() {
        final value = hex.value.trim();
        if (!RegExp(r"^#?(?:[a-fA-F0-9]{6}|[a-fA-F0-9]{8})$").hasMatch(value)) {
          error.textContent = _pickerText(
            "Invalid HEX color.",
            "Geçersiz HEX rengi.",
          );
          return false;
        }
        final parsed = Color.fromHex(value);
        channels[0] = parsed.red ?? 0;
        channels[1] = parsed.green ?? 0;
        channels[2] = parsed.blue ?? 0;
        channels[3] = enableAlpha ? parsed.alpha ?? 255 : 255;
        error.textContent = "";
        update(updateHex: false);
        return true;
      }

      hex.addEventListener(
        "input",
        _pickerEvent((event) {
          readHex();
        }),
      );
      final names = [
        _pickerText("Red", "Kırmızı"),
        _pickerText("Green", "Yeşil"),
        _pickerText("Blue", "Mavi"),
        _pickerText("Opacity", "Saydamlık"),
      ];
      final colors = [
        "var(--tp-red-slider, #F44336)",
        "var(--tp-green-slider, #4CAF50)",
        "var(--tp-blue-slider, #2196F3)",
        "var(--tp-alpha-slider, var(--tp-primary))",
      ];
      for (int i = 0; i < (enableAlpha ? 4 : 3); i++) {
        final index = i;
        final row = _pickerElement("div", className: "tp-between");
        final value = _pickerElement("span", text: "${channels[i]}");
        row.appendChild(_pickerElement("span", text: names[i]));
        row.appendChild(value);
        panel.appendChild(row);
        final slider = _pickerInput(
          type: "range",
          value: "${channels[i]}",
          min: "0",
          max: "255",
          step: "1",
          label: names[i],
        );
        slider.style.setProperty("accent-color", colors[i]);
        slider.addEventListener(
          "input",
          _pickerEvent((event) {
            channels[index] = int.tryParse(slider.value) ?? 0;
            error.textContent = "";
            update();
          }),
        );
        labels.add(value);
        sliders.add(slider);
        panel.appendChild(slider);
      }
      final palette = _pickerElement("div", className: "tp-grid");
      palette.style.setProperty("margin-top", "16px");
      final paletteColors =
          _pickerContext.theme((e) => e.palette) ??
          [
            for (final value in [
              "#F44336",
              "#E91E63",
              "#9C27B0",
              "#673AB7",
              "#3F51B5",
              "#2196F3",
              "#03A9F4",
              "#00BCD4",
              "#009688",
              "#4CAF50",
              "#8BC34A",
              "#CDDC39",
              "#FFEB3B",
              "#FFC107",
              "#FF9800",
              "#FF5722",
              "#795548",
              "#607D8B",
              "#9E9E9E",
              "#FFFFFF",
              "#000000",
            ])
              Color.fromHex(value),
          ];
      for (final value in paletteColors) {
        final button = _pickerButton(
          "",
          () {
            channels[0] = value.red ?? 0;
            channels[1] = value.green ?? 0;
            channels[2] = value.blue ?? 0;
            error.textContent = "";
            update();
          },
          className: "tp-swatch",
          label: value.toHex() ?? value.toCss(),
        );
        button.style.setProperty("background", value.toCss());
        palette.appendChild(button);
      }
      panel.appendChild(palette);
      panel.appendChild(error);
      panel.appendChild(
        _pickerActions(() => close(null), () {
          if (readHex()) close(color());
        }),
      );
      update();
    },
  );
}
