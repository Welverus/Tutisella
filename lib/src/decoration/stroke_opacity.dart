part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stroke-opacity` style property.
///
/// [🇹🇷] `stroke-opacity` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stroke-opacity` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(strokeOpacity: StrokeOpacity.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StrokeOpacity extends PageDecorationValue {
  const StrokeOpacity._(super.value) : super._();
  static const inherit = StrokeOpacity._('inherit');
  static const initial = StrokeOpacity._('initial');
  static const unset = StrokeOpacity._('unset');
  static const revert = StrokeOpacity._('revert');
  static const revertLayer = StrokeOpacity._('revert-layer');

  factory StrokeOpacity.number(num value) =>
      StrokeOpacity._(_cssNumber(value, max: 1));

  factory StrokeOpacity.percent(num value) =>
      StrokeOpacity._('${_cssNumber(value, max: 100)}%');
}
