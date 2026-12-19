part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-style` style property.
///
/// [🇹🇷] `font-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontStyle: FontStyle.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontStyle extends PageDecorationValue {
  const FontStyle._(super.value) : super._();
  static const normal = FontStyle._('normal');
  static const italic = FontStyle._('italic');
  static const oblique = FontStyle._('oblique');
  static const inherit = FontStyle._('inherit');
  static const initial = FontStyle._('initial');
  static const unset = FontStyle._('unset');
  static const revert = FontStyle._('revert');
  static const revertLayer = FontStyle._('revert-layer');
}
