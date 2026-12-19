part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-end-style` style property.
///
/// [🇹🇷] `border-inline-end-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-end-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineEndStyle: BorderInlineEndStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineEndStyle extends PageDecorationValue {
  const BorderInlineEndStyle._(super.value) : super._();
  static const none = BorderInlineEndStyle._('none');
  static const hidden = BorderInlineEndStyle._('hidden');
  static const dotted = BorderInlineEndStyle._('dotted');
  static const dashed = BorderInlineEndStyle._('dashed');
  static const solid = BorderInlineEndStyle._('solid');
  static const double = BorderInlineEndStyle._('double');
  static const groove = BorderInlineEndStyle._('groove');
  static const ridge = BorderInlineEndStyle._('ridge');
  static const inset = BorderInlineEndStyle._('inset');
  static const outset = BorderInlineEndStyle._('outset');
  static const inherit = BorderInlineEndStyle._('inherit');
  static const initial = BorderInlineEndStyle._('initial');
  static const unset = BorderInlineEndStyle._('unset');
  static const revert = BorderInlineEndStyle._('revert');
  static const revertLayer = BorderInlineEndStyle._('revert-layer');
}
