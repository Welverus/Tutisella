part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `math-style` style property.
///
/// [🇹🇷] `math-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `math-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mathStyle: MathStyle.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MathStyle extends PageDecorationValue {
  const MathStyle._(super.value) : super._();
  static const normal = MathStyle._('normal');
  static const compact = MathStyle._('compact');
  static const inherit = MathStyle._('inherit');
  static const initial = MathStyle._('initial');
  static const unset = MathStyle._('unset');
  static const revert = MathStyle._('revert');
  static const revertLayer = MathStyle._('revert-layer');
}
