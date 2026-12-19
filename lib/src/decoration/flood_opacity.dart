part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `flood-opacity` style property.
///
/// [🇹🇷] `flood-opacity` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `flood-opacity` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(floodOpacity: FloodOpacity.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FloodOpacity extends PageDecorationValue {
  const FloodOpacity._(super.value) : super._();
  static const inherit = FloodOpacity._('inherit');
  static const initial = FloodOpacity._('initial');
  static const unset = FloodOpacity._('unset');
  static const revert = FloodOpacity._('revert');
  static const revertLayer = FloodOpacity._('revert-layer');

  factory FloodOpacity.number(num value) =>
      FloodOpacity._(_cssNumber(value, max: 1));

  factory FloodOpacity.percent(num value) =>
      FloodOpacity._('${_cssNumber(value, max: 100)}%');
}
