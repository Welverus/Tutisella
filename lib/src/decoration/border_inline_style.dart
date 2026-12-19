part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-style` style property.
///
/// [🇹🇷] `border-inline-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineStyle: BorderInlineStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineStyle extends PageDecorationValue {
  const BorderInlineStyle._(super.value) : super._();
  static const none = BorderInlineStyle._('none');
  static const hidden = BorderInlineStyle._('hidden');
  static const dotted = BorderInlineStyle._('dotted');
  static const dashed = BorderInlineStyle._('dashed');
  static const solid = BorderInlineStyle._('solid');
  static const double = BorderInlineStyle._('double');
  static const groove = BorderInlineStyle._('groove');
  static const ridge = BorderInlineStyle._('ridge');
  static const inset = BorderInlineStyle._('inset');
  static const outset = BorderInlineStyle._('outset');
  static const inherit = BorderInlineStyle._('inherit');
  static const initial = BorderInlineStyle._('initial');
  static const unset = BorderInlineStyle._('unset');
  static const revert = BorderInlineStyle._('revert');
  static const revertLayer = BorderInlineStyle._('revert-layer');
}
