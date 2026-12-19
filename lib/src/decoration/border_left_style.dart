part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-left-style` style property.
///
/// [🇹🇷] `border-left-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-left-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderLeftStyle: BorderLeftStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderLeftStyle extends PageDecorationValue {
  const BorderLeftStyle._(super.value) : super._();
  static const none = BorderLeftStyle._('none');
  static const hidden = BorderLeftStyle._('hidden');
  static const dotted = BorderLeftStyle._('dotted');
  static const dashed = BorderLeftStyle._('dashed');
  static const solid = BorderLeftStyle._('solid');
  static const double = BorderLeftStyle._('double');
  static const groove = BorderLeftStyle._('groove');
  static const ridge = BorderLeftStyle._('ridge');
  static const inset = BorderLeftStyle._('inset');
  static const outset = BorderLeftStyle._('outset');
  static const inherit = BorderLeftStyle._('inherit');
  static const initial = BorderLeftStyle._('initial');
  static const unset = BorderLeftStyle._('unset');
  static const revert = BorderLeftStyle._('revert');
  static const revertLayer = BorderLeftStyle._('revert-layer');
}
