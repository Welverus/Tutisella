part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `dominant-baseline` style property.
///
/// [🇹🇷] `dominant-baseline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `dominant-baseline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(dominantBaseline: DominantBaseline.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class DominantBaseline extends PageDecorationValue {
  const DominantBaseline._(super.value) : super._();
  static const auto = DominantBaseline._('auto');
  static const useScript = DominantBaseline._('use-script');
  static const noChange = DominantBaseline._('no-change');
  static const resetSize = DominantBaseline._('reset-size');
  static const ideographic = DominantBaseline._('ideographic');
  static const alphabetic = DominantBaseline._('alphabetic');
  static const hanging = DominantBaseline._('hanging');
  static const mathematical = DominantBaseline._('mathematical');
  static const central = DominantBaseline._('central');
  static const middle = DominantBaseline._('middle');
  static const textAfterEdge = DominantBaseline._('text-after-edge');
  static const textBeforeEdge = DominantBaseline._('text-before-edge');
  static const inherit = DominantBaseline._('inherit');
  static const initial = DominantBaseline._('initial');
  static const unset = DominantBaseline._('unset');
  static const revert = DominantBaseline._('revert');
  static const revertLayer = DominantBaseline._('revert-layer');
}
