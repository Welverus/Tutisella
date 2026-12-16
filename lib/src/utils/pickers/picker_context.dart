part of '../state/reactive_web.dart';

final Object _pickerContextKey = Object();

class _PickerContext {
  final List<PickerTheme> themes;
  final List<PickerTexts> texts;
  final List<PickerSettings> settings;
  const _PickerContext(this.themes, this.texts, this.settings);
  T? theme<T>(T? Function(PickerTheme) read) {
    for (final item in themes.reversed) {
      final value = read(item);
      if (value != null) return value;
    }
    return null;
  }

  T? setting<T>(T? Function(PickerSettings) read) {
    for (final item in settings.reversed) {
      final value = read(item);
      if (value != null) return value;
    }
    return null;
  }
}

_PickerContext get _pickerContext {
  final current = Zone.current[_pickerContextKey] as _PickerContext?;
  if (current != null) return current;
  final theme = _currentPage()?.theme;
  return _PickerContext(
    [if (theme != null) theme.pickerTheme],
    [if (theme != null) theme.pickerTexts],
    [if (theme != null) theme.pickerSettings],
  );
}

Future<T?> _withPicker<T>(
  Future<T?> Function() builder, {
  PickerTheme? theme,
  PickerTexts? texts,
  PickerSettings? settings,
}) {
  final current = _pickerContext;
  final context = _PickerContext(
    [...current.themes, if (theme != null) theme],
    [...current.texts, if (texts != null) texts],
    [...current.settings, if (settings != null) settings],
  );
  return runZoned(builder, zoneValues: {_pickerContextKey: context});
}

String get _pickerLanguage {
  return _pickerContext.setting((e) => e.language) ??
      web.document.documentElement?.getAttribute("lang") ??
      "en";
}

bool get _pickerTurkish {
  return _pickerLanguage.toLowerCase().startsWith("tr");
}

bool get _pickerMondayFirst {
  return _pickerContext.setting((e) => e.mondayFirst) ?? _pickerTurkish;
}

bool _pickerDismissible(bool? value) {
  return value ?? _pickerContext.setting((e) => e.dismissible) ?? true;
}

bool _picker24Hour(bool? value) {
  return value ?? _pickerContext.setting((e) => e.use24HourFormat) ?? true;
}

JSFunction _pickerEvent(void Function(web.Event) callback) {
  return Zone.current.bindUnaryCallbackGuarded<web.Event>(callback).toJS;
}

JSFunction _pickerMouseEvent(void Function(web.MouseEvent) callback) {
  return Zone.current.bindUnaryCallbackGuarded<web.MouseEvent>(callback).toJS;
}
