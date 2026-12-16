part of '../state/reactive_web.dart';

String _pickerText(
  String en,
  String tr, {
  Map<String, Object> values = const {},
}) {
  const titles = {
    "Select color",
    "Select date",
    "Select dates",
    "Select time",
    "Select duration",
    "Select number",
    "Select item",
    "Select items",
  };
  String? result;
  for (final texts in _pickerContext.texts.reversed) {
    result = texts.messages[en];
    if (result == null && titles.contains(en)) {
      result = texts.title;
    }
    if (result == null && en == "Cancel") {
      result = texts.cancel;
    }
    if (result == null && const {"OK", "Save"}.contains(en)) {
      result = texts.confirm;
    }
    if (result != null) break;
  }
  var text = result ?? (_pickerTurkish ? tr : en);
  for (final entry in values.entries) {
    text = text.replaceAll("{${entry.key}}", "${entry.value}");
  }
  return text;
}

web.HTMLElement _pickerElement(String tag, {String? text, String? className}) {
  final element = web.document.createElement(tag) as web.HTMLElement;
  if (text != null) element.textContent = text;
  if (className != null) element.className = className;
  return element;
}

web.HTMLButtonElement _pickerButton(
  String text,
  void Function() action, {
  String className = "",
  bool disabled = false,
  String? label,
}) {
  final button = _pickerElement(
    "button",
    text: text,
    className: className,
  ) as web.HTMLButtonElement;
  button.type = "button";
  button.disabled = disabled;
  if (label != null) {
    button.setAttribute("aria-label", label);
    button.title = label;
  }
  button.addEventListener(
    "click",
    _pickerEvent((event) {
      if (!button.disabled) action();
    }),
  );
  return button;
}

web.HTMLInputElement _pickerInput({
  String type = "text",
  String value = "",
  String? label,
  String? min,
  String? max,
  String? step,
}) {
  final input = _pickerElement("input") as web.HTMLInputElement;
  input.type = type;
  input.value = value;
  if (label != null) input.setAttribute("aria-label", label);
  if (min != null) input.min = min;
  if (max != null) input.max = max;
  if (step != null) input.step = step;
  return input;
}

web.HTMLElement _pickerField(String label, web.HTMLElement input) {
  final field = _pickerElement("label", className: "tp-field");
  field.appendChild(_pickerElement("span", text: label));
  field.appendChild(input);
  return field;
}

web.HTMLElement _pickerActions(
  void Function() cancel,
  void Function() confirm, {
  String? confirmText,
}) {
  final actions = _pickerElement("div", className: "tp-actions");
  actions.appendChild(_pickerButton(_pickerText("Cancel", "İptal"), cancel));
  actions.appendChild(
    _pickerButton(confirmText ?? _pickerText("OK", "Tamam"), confirm),
  );
  return actions;
}

web.HTMLElement _pickerError() {
  final error = _pickerElement("div", className: "tp-error");
  error.setAttribute("role", "alert");
  return error;
}

Future<T?> _showPicker<T>({
  required String title,
  required void Function(web.HTMLElement panel, void Function(T?) close)
  builder,
  double width = 360,
  bool fullScreen = false,
  bool dismissible = true,
}) async {
  final root = _getOverlayRoot();
  if (root == null) return null;
  final context = _pickerContext;
  final duration =
      web.window.matchMedia("(prefers-reduced-motion: reduce)").matches
      ? Duration.zero
      : context.theme((e) => e.animationDuration) ??
            const Duration(milliseconds: 200);
  final ms = math.max(0, duration.inMilliseconds);
  final id = "picker-${++_pickerThemeId}";
  final dialog = _pickerElement("dialog") as web.HTMLDialogElement;
  dialog.setAttribute("data-tutisella-picker", id);
  dialog.setAttribute("aria-label", title);
  dialog.setAttribute("autofocus", "");
  dialog.style.cssText =
      """
position:fixed;
inset:0;
width:100%;
height:100%;
max-width:none;
max-height:none;
margin:0;
padding:0;
border:0;
border-radius:0;
background:transparent;
display:flex;
align-items:center;
justify-content:center;
overflow:clip;
pointer-events:auto;
box-sizing:border-box;
transition:background-color ${ms}ms ease;
""";
  final host = _pickerElement("div", className: "tp-host");
  host.style.cssText =
      """
width:${fullScreen ? "100%" : "${width}px"};
max-width:${fullScreen ? "100%" : "calc(100% - 32px)"};
max-height:${fullScreen ? "100dvh" : "calc(100dvh - 32px)"};
height:${fullScreen ? "100dvh" : "auto"};
overflow:auto;
overscroll-behavior:contain;
border-radius:${fullScreen ? "0" : "28px"};
transform:scale(var(--tp-initial-scale, 0.92));
opacity:0;
transition:transform ${ms}ms ease, opacity ${ms}ms ease;
""";
  final panel = _pickerElement("div", className: "tutisella-picker");
  final page = _currentPage();
  final theme = page?.theme;
  final dark = page?.isDarkTheme ?? true;
  final colors = <String, String>{
    "--tp-surface": theme?.surface?.toCss() ?? (dark ? "#2B2930" : "#ECE6F0"),
    "--tp-text": theme?.textColor?.toCss() ?? (dark ? "#E6E1E5" : "#1D1B20"),
    "--tp-primary": theme?.primary?.toCss() ?? (dark ? "#D0BCFF" : "#6750A4"),
    "--tp-on-primary":
        theme?.onPrimary?.toCss() ?? (dark ? "#381E72" : "#FFFFFF"),
    "--tp-container":
        theme?.secondSurface?.toCss() ?? (dark ? "#4A4458" : "#EADDFF"),
    "--tp-outline":
        theme?.borderColor?.toCss() ?? (dark ? "#938F99" : "#79747E"),
    "--tp-error": dark ? "#F2B8B5" : "#B3261E",
    "color-scheme": dark ? "dark" : "light",
    "min-height": fullScreen ? "100dvh" : "0",
  };
  for (final color in colors.entries) {
    panel.style.setProperty(color.key, color.value);
  }
  final style = _pickerElement("style");
  style.textContent = "$_pickerCSS\n${_pickerThemeCSS(id)}";
  final entry = _ModalEntry(
    id: _nextOverlayId(),
    dialog: dialog,
    host: host,
    duration: Duration(milliseconds: ms),
    centered: true,
  );
  try {
    builder(panel, (value) {
      if (_modals.contains(entry)) {
        unawaited(_closeModal(entry, value));
      }
    });
    if (_modals.isEmpty) _lockModalScroll();
    _modals.add(entry);
    host.appendChild(panel);
    dialog.appendChild(style);
    dialog.appendChild(host);
    root.appendChild(dialog);
    dialog.addEventListener(
      "click",
      _pickerEvent((event) {
        if (dismissible && event.target == dialog) {
          unawaited(_closeModal(entry));
        }
      }),
    );
    dialog.addEventListener(
      "cancel",
      _pickerEvent((event) {
        event.preventDefault();
        if (dismissible) unawaited(_closeModal(entry));
      }),
    );
    dialog.addEventListener(
      "close",
      _pickerEvent((event) {
        _finishModal(entry, null);
      }),
    );
    dialog.showModal();
    host.getBoundingClientRect();
    host.style.setProperty("opacity", "1");
    host.style.setProperty("transform", "scale(1)");
    dialog.style.setProperty(
      "background-color",
      "var(--tp-scrim, rgba(0,0,0,0.32))",
    );
    final result = await entry.result.future;
    return result is T ? result : null;
  } catch (e) {
    log.warning("Seçici açılamadı: $e", sender: "PICKER");
    _finishModal(entry, null);
    return null;
  }
}

const String _pickerCSS = """
dialog[data-tutisella-picker]::backdrop {
  background: transparent;
}
.tutisella-picker {
  box-sizing: border-box;
  background: var(--tp-surface);
  color: var(--tp-text);
  font-family: Roboto, Arial, sans-serif;
  font-size: 14px;
  line-height: 1.4;
  padding: 24px;
}
.tutisella-picker * {
  box-sizing: border-box;
}
.tutisella-picker button {
  appearance: none;
  background: transparent;
  color: var(--tp-primary);
  font: inherit;
  font-weight: 500;
  border: 0;
  border-radius: 100px;
  box-shadow: none;
  cursor: pointer;
  min-height: 40px;
  padding: 0 12px;
  margin: 0;
}
.tutisella-picker button:hover:not(:disabled) {
  background: var(--tp-hover, color-mix(in srgb, var(--tp-primary) 10%, transparent));
}
.tutisella-picker button:focus-visible {
  outline: 2px solid var(--tp-primary);
  outline-offset: 2px;
}
.tutisella-picker button:disabled {
  opacity: .35;
  cursor: default;
}
.tutisella-picker .tp-selected,
.tutisella-picker .tp-selected:hover:not(:disabled) {
  background: var(--tp-primary);
  color: var(--tp-on-primary);
}
.tutisella-picker .tp-title {
  font-size: 24px;
  font-weight: 400;
  line-height: 32px;
  margin-bottom: 16px;
}
.tutisella-picker .tp-label {
  font-size: 14px;
  font-weight: 500;
  margin-bottom: 12px;
}
.tutisella-picker .tp-headline {
  font-size: 32px;
  line-height: 40px;
  font-weight: 400;
}
.tutisella-picker .tp-row {
  display: flex;
  align-items: center;
  gap: 8px;
}
.tutisella-picker .tp-between {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
}
.tutisella-picker .tp-actions {
  display: flex;
  justify-content: flex-end;
  gap: 8px;
  margin-top: 20px;
}
.tutisella-picker .tp-field {
  display: flex;
  flex-direction: column;
  gap: 6px;
  margin: 12px 0;
  min-width: 0;
}
.tutisella-picker input:not([type=checkbox]):not([type=range]) {
  display: block;
  width: 100%;
  min-width: 0;
  background: transparent;
  color: var(--tp-text);
  border: 1px solid var(--tp-outline);
  border-radius: 4px;
  padding: 14px 12px;
  font: inherit;
  box-shadow: none;
}
.tutisella-picker input:focus-visible {
  outline: 2px solid var(--tp-primary);
  outline-offset: -1px;
}
.tutisella-picker input[type=range],
.tutisella-picker input[type=checkbox] {
  accent-color: var(--tp-primary);
}
.tutisella-picker input[type=range] {
  width: 100%;
}
.tutisella-picker .tp-error {
  color: var(--tp-error);
  font-size: 12px;
  margin-top: 8px;
}
.tutisella-picker .tp-error:empty {
  display: none;
}
.tutisella-picker .tp-grid {
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  gap: 2px;
  text-align: center;
  align-items: center;
}
.tutisella-picker .tp-day {
  min-width: 0;
  width: 100%;
  height: 40px;
  padding: 0;
  color: var(--tp-text);
  border-radius: 100px;
}
.tutisella-picker .tp-day.tp-selected {
  color: var(--tp-on-primary);
}
.tutisella-picker .tp-today {
  border: 1px solid var(--tp-primary);
  color: var(--tp-primary);
}
.tutisella-picker .tp-in-range {
  background: var(--tp-container);
  border-radius: 0;
}
.tutisella-picker .tp-weekday {
  opacity: .7;
  line-height: 36px;
  font-size: 12px;
}
.tutisella-picker .tp-years {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 8px;
  max-height: 276px;
  overflow: auto;
}
.tutisella-picker .tp-time {
  font-size: clamp(32px, 10vw, 56px);
  font-weight: 400;
  border-radius: 8px;
  background: var(--tp-container);
  color: var(--tp-text);
  flex: 1;
  min-width: 0;
  height: 80px;
}
.tutisella-picker .tp-dial {
  position: relative;
  background: var(--tp-container);
  width: min(256px, 100%);
  aspect-ratio: 1;
  border-radius: 50%;
  margin: 24px auto 8px;
}
.tutisella-picker .tp-dial-number {
  position: absolute;
  width: 36px;
  height: 36px;
  min-height: 36px;
  padding: 0;
  transform: translate(-50%, -50%);
  color: var(--tp-text);
}
.tutisella-picker .tp-hand {
  position: absolute;
  left: 50%;
  bottom: 50%;
  width: 2px;
  background: var(--tp-primary);
  transform-origin: bottom center;
  pointer-events: none;
}
.tutisella-picker .tp-center-dot {
  position: absolute;
  top: 50%;
  left: 50%;
  width: 8px;
  height: 8px;
  border-radius: 50%;
  transform: translate(-50%, -50%);
  background: var(--tp-primary);
}
.tutisella-picker .tp-list {
  max-height: min(320px, 45dvh);
  overflow: auto;
  display: flex;
  flex-direction: column;
  gap: 4px;
}
.tutisella-picker .tp-list button {
  text-align: start;
  border-radius: 8px;
  min-height: 48px;
}
.tutisella-picker .tp-swatch {
  width: 100%;
  min-height: 0;
  aspect-ratio: 1;
  border: 1px solid var(--tp-outline);
  border-radius: 50%;
}
""";
