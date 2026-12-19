part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-style` style property.
///
/// [🇹🇷] `border-block-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockStyle: BorderBlockStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockStyle extends PageDecorationValue {
  const BorderBlockStyle._(super.value) : super._();
  static const none = BorderBlockStyle._('none');
  static const hidden = BorderBlockStyle._('hidden');
  static const dotted = BorderBlockStyle._('dotted');
  static const dashed = BorderBlockStyle._('dashed');
  static const solid = BorderBlockStyle._('solid');
  static const double = BorderBlockStyle._('double');
  static const groove = BorderBlockStyle._('groove');
  static const ridge = BorderBlockStyle._('ridge');
  static const inset = BorderBlockStyle._('inset');
  static const outset = BorderBlockStyle._('outset');
  static const inherit = BorderBlockStyle._('inherit');
  static const initial = BorderBlockStyle._('initial');
  static const unset = BorderBlockStyle._('unset');
  static const revert = BorderBlockStyle._('revert');
  static const revertLayer = BorderBlockStyle._('revert-layer');
}
