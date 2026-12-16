part of '../state/reactive_web.dart';

Future<TimeOfDay?> _showTimePicker({
  TimeOfDay? initialTime,
  bool use24HourFormat = true,
  bool dismissible = true,
}) async {
  final initial = initialTime ?? TimeOfDay.now();
  if (initial.hour < 0 ||
      initial.hour > 23 ||
      initial.minute < 0 ||
      initial.minute > 59) {
    log.warning("Geçersiz başlangıç saati.", sender: "PICKER");
    return null;
  }
  int hour = initial.hour;
  int minute = initial.minute;
  bool selectHour = true;
  bool inputMode = false;
  String two(int value) => value.toString().padLeft(2, "0");
  final title = _pickerText("Select time", "Saat seç");
  return _showPicker<TimeOfDay>(
    title: title,
    width: use24HourFormat ? 328 : 360,
    dismissible: dismissible,
    builder: (panel, close) {
      late void Function() draw;
      draw = () {
        panel.textContent = "";
        panel.appendChild(
          _pickerElement("div", text: title, className: "tp-label"),
        );
        final header = _pickerElement("div", className: "tp-row");
        final displayHour = use24HourFormat
            ? hour
            : hour % 12 == 0
            ? 12
            : hour % 12;
        web.HTMLInputElement? hourInput;
        web.HTMLInputElement? minuteInput;
        final error = _pickerError();
        bool readInputs() {
          if (!inputMode) return true;
          final h = int.tryParse(hourInput!.value);
          final m = int.tryParse(minuteInput!.value);
          if (h == null ||
              m == null ||
              h < (use24HourFormat ? 0 : 1) ||
              h > (use24HourFormat ? 23 : 12) ||
              m < 0 ||
              m > 59) {
            error.textContent = _pickerText(
              "Enter a valid time.",
              "Geçerli bir saat gir.",
            );
            return false;
          }
          hour = use24HourFormat ? h : h % 12 + (hour >= 12 ? 12 : 0);
          minute = m;
          return true;
        }

        if (inputMode) {
          hourInput = _pickerInput(
            type: "number",
            value: two(displayHour),
            min: use24HourFormat ? "0" : "1",
            max: use24HourFormat ? "23" : "12",
            step: "1",
            label: _pickerText("Hour", "Saat"),
          );
          minuteInput = _pickerInput(
            type: "number",
            value: two(minute),
            min: "0",
            max: "59",
            step: "1",
            label: _pickerText("Minute", "Dakika"),
          );
          hourInput.style.setProperty("font-size", "32px");
          minuteInput.style.setProperty("font-size", "32px");
          final hourField = _pickerField(
            _pickerText("Hour", "Saat"),
            hourInput,
          );
          final minuteField = _pickerField(
            _pickerText("Minute", "Dakika"),
            minuteInput,
          );
          hourField.style.setProperty("flex", "1");
          minuteField.style.setProperty("flex", "1");
          header.appendChild(hourField);
          header.appendChild(_pickerElement("span", text: ":"));
          header.appendChild(minuteField);
        } else {
          header.appendChild(
            _pickerButton(
              two(displayHour),
              () {
                selectHour = true;
                draw();
              },
              className: "tp-time ${selectHour ? "tp-selected" : ""}",
              label: _pickerText("Select hour", "Saati seç"),
            ),
          );
          final colon = _pickerElement("span", text: ":");
          colon.style.setProperty("font-size", "48px");
          header.appendChild(colon);
          header.appendChild(
            _pickerButton(
              two(minute),
              () {
                selectHour = false;
                draw();
              },
              className: "tp-time ${!selectHour ? "tp-selected" : ""}",
              label: _pickerText("Select minute", "Dakikayı seç"),
            ),
          );
        }
        if (!use24HourFormat) {
          final period = _pickerElement("div");
          period.style.cssText = """
display:flex;
flex-direction:column;
border:1px solid var(--tp-outline);
border-radius:8px;
overflow:hidden;
""";
          for (final pm in [false, true]) {
            period.appendChild(
              _pickerButton(pm ? "PM" : "AM", () {
                if (!readInputs()) return;
                hour = hour % 12 + (pm ? 12 : 0);
                draw();
              }, className: (hour >= 12) == pm ? "tp-selected" : ""),
            );
          }
          header.appendChild(period);
        }
        panel.appendChild(header);
        if (!inputMode) {
          final dial = _pickerElement("div", className: "tp-dial");
          final hand = _pickerElement("div", className: "tp-hand");
          final angle = selectHour ? (hour % 12) * 30 : minute * 6;
          final inner = selectHour && use24HourFormat && hour >= 12;
          final radius = inner ? 28 : 40;
          hand.style.cssText =
              """
height:$radius%;
transform:translateX(-50%) rotate(${angle}deg);
""";
          dial.appendChild(hand);
          dial.appendChild(_pickerElement("div", className: "tp-center-dot"));
          void chooseHour(int value) {
            hour = use24HourFormat ? value : value % 12 + (hour >= 12 ? 12 : 0);
            selectHour = false;
            draw();
          }

          void chooseMinute(int value) {
            minute = value;
            draw();
          }

          void number(
            int value,
            String label,
            double position,
            double distance,
            bool selected,
            void Function() action,
          ) {
            final radians = position * math.pi / 180;
            final x = 50 + math.sin(radians) * distance;
            final y = 50 - math.cos(radians) * distance;
            final button = _pickerButton(
              label,
              action,
              className: "tp-dial-number ${selected ? "tp-selected" : ""}",
            );
            button.style.setProperty("left", "$x%");
            button.style.setProperty("top", "$y%");
            dial.appendChild(button);
          }

          if (selectHour) {
            final count = use24HourFormat ? 24 : 12;
            for (int i = 0; i < count; i++) {
              final value = i;
              final label = use24HourFormat
                  ? two(value)
                  : "${value == 0 ? 12 : value}";
              number(
                value,
                label,
                (value % 12) * 30.0,
                value >= 12 ? 28 : 40,
                use24HourFormat ? hour == value : hour % 12 == value,
                () => chooseHour(value),
              );
            }
          } else {
            for (int i = 0; i < 60; i += 5) {
              final value = i;
              number(
                value,
                two(value),
                value * 6.0,
                40,
                minute == value,
                () => chooseMinute(value),
              );
            }
          }
          dial.addEventListener(
            "click",
            _pickerMouseEvent((event) {
              if (event.target != dial) return;
              final rect = dial.getBoundingClientRect();
              final x = event.clientX - rect.left - rect.width / 2;
              final y = event.clientY - rect.top - rect.height / 2;
              final distance = math.sqrt(x * x + y * y);
              if (distance < rect.width * .12) return;
              final degrees = (math.atan2(x, -y) * 180 / math.pi + 360) % 360;
              if (selectHour) {
                final value = (degrees / 30).round() % 12;
                final inside = use24HourFormat && distance < rect.width * .34;
                chooseHour(value + (inside ? 12 : 0));
              } else {
                chooseMinute((degrees / 6).round() % 60);
              }
            }),
          );
          panel.appendChild(dial);
        }
        panel.appendChild(error);
        final footer = _pickerElement("div", className: "tp-between");
        footer.appendChild(
          _pickerButton(
            inputMode ? "◷" : "⌨",
            () {
              if (!readInputs()) return;
              inputMode = !inputMode;
              draw();
            },
            label: inputMode
                ? _pickerText("Clock mode", "Saat kadranı")
                : _pickerText("Keyboard mode", "Klavye ile giriş"),
          ),
        );
        footer.appendChild(
          _pickerActions(() => close(null), () {
            if (!readInputs()) return;
            close(TimeOfDay(hour: hour, minute: minute));
          }),
        );
        panel.appendChild(footer);
      };
      draw();
    },
  );
}
