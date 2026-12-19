part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-start-style` style property.
///
/// [🇹🇷] `border-inline-start-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-start-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineStartStyle: BorderInlineStartStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineStartStyle extends PageDecorationValue {
  const BorderInlineStartStyle._(super.value) : super._();
  static const none = BorderInlineStartStyle._('none');
  static const hidden = BorderInlineStartStyle._('hidden');
  static const dotted = BorderInlineStartStyle._('dotted');
  static const dashed = BorderInlineStartStyle._('dashed');
  static const solid = BorderInlineStartStyle._('solid');
  static const double = BorderInlineStartStyle._('double');
  static const groove = BorderInlineStartStyle._('groove');
  static const ridge = BorderInlineStartStyle._('ridge');
  static const inset = BorderInlineStartStyle._('inset');
  static const outset = BorderInlineStartStyle._('outset');
  static const inherit = BorderInlineStartStyle._('inherit');
  static const initial = BorderInlineStartStyle._('initial');
  static const unset = BorderInlineStartStyle._('unset');
  static const revert = BorderInlineStartStyle._('revert');
  static const revertLayer = BorderInlineStartStyle._('revert-layer');
}
