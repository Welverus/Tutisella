part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stop-opacity` style property.
///
/// [🇹🇷] `stop-opacity` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stop-opacity` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(stopOpacity: StopOpacity.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StopOpacity extends PageDecorationValue {
  const StopOpacity._(super.value) : super._();
  static const inherit = StopOpacity._('inherit');
  static const initial = StopOpacity._('initial');
  static const unset = StopOpacity._('unset');
  static const revert = StopOpacity._('revert');
  static const revertLayer = StopOpacity._('revert-layer');

  factory StopOpacity.number(num value) =>
      StopOpacity._(_cssNumber(value, max: 1));

  factory StopOpacity.percent(num value) =>
      StopOpacity._('${_cssNumber(value, max: 100)}%');
}
