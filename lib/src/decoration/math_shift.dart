part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `math-shift` style property.
///
/// [🇹🇷] `math-shift` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `math-shift` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mathShift: MathShift.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MathShift extends PageDecorationValue {
  const MathShift._(super.value) : super._();
  static const normal = MathShift._('normal');
  static const compact = MathShift._('compact');
  static const inherit = MathShift._('inherit');
  static const initial = MathShift._('initial');
  static const unset = MathShift._('unset');
  static const revert = MathShift._('revert');
  static const revertLayer = MathShift._('revert-layer');
}
