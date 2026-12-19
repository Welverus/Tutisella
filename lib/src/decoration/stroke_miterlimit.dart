part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stroke-miterlimit` style property.
///
/// [🇹🇷] `stroke-miterlimit` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stroke-miterlimit` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(strokeMiterlimit: StrokeMiterlimit.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StrokeMiterlimit extends PageDecorationValue {
  const StrokeMiterlimit._(super.value) : super._();
  static const inherit = StrokeMiterlimit._('inherit');
  static const initial = StrokeMiterlimit._('initial');
  static const unset = StrokeMiterlimit._('unset');
  static const revert = StrokeMiterlimit._('revert');
  static const revertLayer = StrokeMiterlimit._('revert-layer');

  factory StrokeMiterlimit.number(num value) =>
      StrokeMiterlimit._(_cssNumber(value, min: 1));
}
