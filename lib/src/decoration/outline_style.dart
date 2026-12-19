part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `outline-style` style property.
///
/// [🇹🇷] `outline-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `outline-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(outlineStyle: OutlineStyle.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OutlineStyle extends PageDecorationValue {
  const OutlineStyle._(super.value) : super._();
  static const auto = OutlineStyle._('auto');
  static const none = OutlineStyle._('none');
  static const dotted = OutlineStyle._('dotted');
  static const dashed = OutlineStyle._('dashed');
  static const solid = OutlineStyle._('solid');
  static const double = OutlineStyle._('double');
  static const groove = OutlineStyle._('groove');
  static const ridge = OutlineStyle._('ridge');
  static const inset = OutlineStyle._('inset');
  static const outset = OutlineStyle._('outset');
  static const inherit = OutlineStyle._('inherit');
  static const initial = OutlineStyle._('initial');
  static const unset = OutlineStyle._('unset');
  static const revert = OutlineStyle._('revert');
  static const revertLayer = OutlineStyle._('revert-layer');
}
