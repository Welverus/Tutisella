part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-bottom-style` style property.
///
/// [🇹🇷] `border-bottom-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-bottom-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBottomStyle: BorderBottomStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBottomStyle extends PageDecorationValue {
  const BorderBottomStyle._(super.value) : super._();
  static const none = BorderBottomStyle._('none');
  static const hidden = BorderBottomStyle._('hidden');
  static const dotted = BorderBottomStyle._('dotted');
  static const dashed = BorderBottomStyle._('dashed');
  static const solid = BorderBottomStyle._('solid');
  static const double = BorderBottomStyle._('double');
  static const groove = BorderBottomStyle._('groove');
  static const ridge = BorderBottomStyle._('ridge');
  static const inset = BorderBottomStyle._('inset');
  static const outset = BorderBottomStyle._('outset');
  static const inherit = BorderBottomStyle._('inherit');
  static const initial = BorderBottomStyle._('initial');
  static const unset = BorderBottomStyle._('unset');
  static const revert = BorderBottomStyle._('revert');
  static const revertLayer = BorderBottomStyle._('revert-layer');
}
