part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-decoration-style` style property.
///
/// [🇹🇷] `text-decoration-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-decoration-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textDecorationStyle: TextDecorationStyle.solid)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextDecorationStyle extends PageDecorationValue {
  const TextDecorationStyle._(super.value) : super._();
  static const solid = TextDecorationStyle._('solid');
  static const double = TextDecorationStyle._('double');
  static const dotted = TextDecorationStyle._('dotted');
  static const dashed = TextDecorationStyle._('dashed');
  static const wavy = TextDecorationStyle._('wavy');
  static const inherit = TextDecorationStyle._('inherit');
  static const initial = TextDecorationStyle._('initial');
  static const unset = TextDecorationStyle._('unset');
  static const revert = TextDecorationStyle._('revert');
  static const revertLayer = TextDecorationStyle._('revert-layer');
}
