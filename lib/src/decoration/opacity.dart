part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `opacity` style property.
///
/// [🇹🇷] `opacity` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `opacity` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(opacity: Opacity.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Opacity extends PageDecorationValue {
  const Opacity._(super.value) : super._();
  static const inherit = Opacity._('inherit');
  static const initial = Opacity._('initial');
  static const unset = Opacity._('unset');
  static const revert = Opacity._('revert');
  static const revertLayer = Opacity._('revert-layer');

  factory Opacity.number(num value) =>
      Opacity._(_cssNumber(value, min: 0, max: 1));

  factory Opacity.percent(num value) =>
      Opacity._('${_cssNumber(value, min: 0, max: 100)}%');
}
