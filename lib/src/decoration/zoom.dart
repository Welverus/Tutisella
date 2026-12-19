part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `zoom` style property.
///
/// [🇹🇷] `zoom` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `zoom` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(zoom: Zoom.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Zoom extends PageDecorationValue {
  const Zoom._(super.value) : super._();
  static const normal = Zoom._('normal');
  static const reset = Zoom._('reset');
  static const inherit = Zoom._('inherit');
  static const initial = Zoom._('initial');
  static const unset = Zoom._('unset');
  static const revert = Zoom._('revert');
  static const revertLayer = Zoom._('revert-layer');

  factory Zoom.number(num value) => Zoom._(_cssNumber(value, min: 0));

  factory Zoom.percent(num value) => Zoom._('${_cssNumber(value, min: 0)}%');
}
