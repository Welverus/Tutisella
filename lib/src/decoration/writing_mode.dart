part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `writing-mode` style property.
///
/// [🇹🇷] `writing-mode` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `writing-mode` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(writingMode: WritingMode.horizontalTb)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WritingMode extends PageDecorationValue {
  const WritingMode._(super.value) : super._();
  static const horizontalTb = WritingMode._('horizontal-tb');
  static const verticalRl = WritingMode._('vertical-rl');
  static const verticalLr = WritingMode._('vertical-lr');
  static const sidewaysRl = WritingMode._('sideways-rl');
  static const sidewaysLr = WritingMode._('sideways-lr');
  static const lrTb = WritingMode._('lr-tb');
  static const rlTb = WritingMode._('rl-tb');
  static const tbRl = WritingMode._('tb-rl');
  static const lr = WritingMode._('lr');
  static const rl = WritingMode._('rl');
  static const tb = WritingMode._('tb');
  static const inherit = WritingMode._('inherit');
  static const initial = WritingMode._('initial');
  static const unset = WritingMode._('unset');
  static const revert = WritingMode._('revert');
  static const revertLayer = WritingMode._('revert-layer');
}
