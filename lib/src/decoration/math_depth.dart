part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `math-depth` style property.
///
/// [🇹🇷] `math-depth` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `math-depth` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mathDepth: MathDepth.autoAdd)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MathDepth extends PageDecorationValue {
  const MathDepth._(super.value) : super._();
  static const autoAdd = MathDepth._('auto-add');
  static const inherit = MathDepth._('inherit');
  static const initial = MathDepth._('initial');
  static const unset = MathDepth._('unset');
  static const revert = MathDepth._('revert');
  static const revertLayer = MathDepth._('revert-layer');

  factory MathDepth.number(int value) =>
      MathDepth._(_cssNumber(value, integer: true));
}
