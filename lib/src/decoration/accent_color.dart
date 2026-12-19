part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `accent-color` style property.
///
/// [🇹🇷] `accent-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `accent-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(accentColor: AccentColor.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AccentColor extends PageDecorationValue {
  const AccentColor._(super.value) : super._();
  static const auto = AccentColor._('auto');
  static const inherit = AccentColor._('inherit');
  static const initial = AccentColor._('initial');
  static const unset = AccentColor._('unset');
  static const revert = AccentColor._('revert');
  static const revertLayer = AccentColor._('revert-layer');
}
