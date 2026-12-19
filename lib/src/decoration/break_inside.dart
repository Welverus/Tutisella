part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `break-inside` style property.
///
/// [🇹🇷] `break-inside` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `break-inside` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(breakInside: BreakInside.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BreakInside extends PageDecorationValue {
  const BreakInside._(super.value) : super._();
  static const auto = BreakInside._('auto');
  static const avoid = BreakInside._('avoid');
  static const avoidPage = BreakInside._('avoid-page');
  static const avoidColumn = BreakInside._('avoid-column');
  static const avoidRegion = BreakInside._('avoid-region');
  static const inherit = BreakInside._('inherit');
  static const initial = BreakInside._('initial');
  static const unset = BreakInside._('unset');
  static const revert = BreakInside._('revert');
  static const revertLayer = BreakInside._('revert-layer');
}
