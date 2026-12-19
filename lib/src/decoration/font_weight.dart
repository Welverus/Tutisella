part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-weight` style property.
///
/// [🇹🇷] `font-weight` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-weight` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontWeight: FontWeight.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontWeight extends PageDecorationValue {
  const FontWeight._(super.value) : super._();
  static const normal = FontWeight._('normal');
  static const bold = FontWeight._('bold');
  static const bolder = FontWeight._('bolder');
  static const lighter = FontWeight._('lighter');
  static const inherit = FontWeight._('inherit');
  static const initial = FontWeight._('initial');
  static const unset = FontWeight._('unset');
  static const revert = FontWeight._('revert');
  static const revertLayer = FontWeight._('revert-layer');

  factory FontWeight.number(num value) =>
      FontWeight._(_cssNumber(value, min: 1, max: 1000));
}
