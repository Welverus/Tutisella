part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `widows` style property.
///
/// [🇹🇷] `widows` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `widows` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(widows: Widows.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Widows extends PageDecorationValue {
  const Widows._(super.value) : super._();
  static const inherit = Widows._('inherit');
  static const initial = Widows._('initial');
  static const unset = Widows._('unset');
  static const revert = Widows._('revert');
  static const revertLayer = Widows._('revert-layer');

  factory Widows.number(int value) =>
      Widows._(_cssNumber(value, integer: true));
}
