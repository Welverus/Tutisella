part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `alignment-baseline` style property.
///
/// [🇹🇷] `alignment-baseline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `alignment-baseline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(alignmentBaseline: AlignmentBaseline.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AlignmentBaseline extends PageDecorationValue {
  const AlignmentBaseline._(super.value) : super._();
  static const auto = AlignmentBaseline._('auto');
  static const baseline = AlignmentBaseline._('baseline');
  static const beforeEdge = AlignmentBaseline._('before-edge');
  static const textBeforeEdge = AlignmentBaseline._('text-before-edge');
  static const middle = AlignmentBaseline._('middle');
  static const central = AlignmentBaseline._('central');
  static const afterEdge = AlignmentBaseline._('after-edge');
  static const textAfterEdge = AlignmentBaseline._('text-after-edge');
  static const ideographic = AlignmentBaseline._('ideographic');
  static const alphabetic = AlignmentBaseline._('alphabetic');
  static const hanging = AlignmentBaseline._('hanging');
  static const mathematical = AlignmentBaseline._('mathematical');
  static const inherit = AlignmentBaseline._('inherit');
  static const initial = AlignmentBaseline._('initial');
  static const unset = AlignmentBaseline._('unset');
  static const revert = AlignmentBaseline._('revert');
  static const revertLayer = AlignmentBaseline._('revert-layer');
}
