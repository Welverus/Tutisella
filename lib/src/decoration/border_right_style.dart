part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-right-style` style property.
///
/// [🇹🇷] `border-right-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-right-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderRightStyle: BorderRightStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderRightStyle extends PageDecorationValue {
  const BorderRightStyle._(super.value) : super._();
  static const none = BorderRightStyle._('none');
  static const hidden = BorderRightStyle._('hidden');
  static const dotted = BorderRightStyle._('dotted');
  static const dashed = BorderRightStyle._('dashed');
  static const solid = BorderRightStyle._('solid');
  static const double = BorderRightStyle._('double');
  static const groove = BorderRightStyle._('groove');
  static const ridge = BorderRightStyle._('ridge');
  static const inset = BorderRightStyle._('inset');
  static const outset = BorderRightStyle._('outset');
  static const inherit = BorderRightStyle._('inherit');
  static const initial = BorderRightStyle._('initial');
  static const unset = BorderRightStyle._('unset');
  static const revert = BorderRightStyle._('revert');
  static const revertLayer = BorderRightStyle._('revert-layer');
}
