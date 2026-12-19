part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `line-break` style property.
///
/// [🇹🇷] `line-break` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `line-break` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(lineBreak: LineBreak.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class LineBreak extends PageDecorationValue {
  const LineBreak._(super.value) : super._();
  static const auto = LineBreak._('auto');
  static const loose = LineBreak._('loose');
  static const normal = LineBreak._('normal');
  static const strict = LineBreak._('strict');
  static const anywhere = LineBreak._('anywhere');
  static const inherit = LineBreak._('inherit');
  static const initial = LineBreak._('initial');
  static const unset = LineBreak._('unset');
  static const revert = LineBreak._('revert');
  static const revertLayer = LineBreak._('revert-layer');
}
