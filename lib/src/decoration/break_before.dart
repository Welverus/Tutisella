part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `break-before` style property.
///
/// [🇹🇷] `break-before` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `break-before` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(breakBefore: BreakBefore.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BreakBefore extends PageDecorationValue {
  const BreakBefore._(super.value) : super._();
  static const auto = BreakBefore._('auto');
  static const avoid = BreakBefore._('avoid');
  static const always = BreakBefore._('always');
  static const all = BreakBefore._('all');
  static const avoidPage = BreakBefore._('avoid-page');
  static const page = BreakBefore._('page');
  static const left = BreakBefore._('left');
  static const right = BreakBefore._('right');
  static const recto = BreakBefore._('recto');
  static const verso = BreakBefore._('verso');
  static const avoidColumn = BreakBefore._('avoid-column');
  static const column = BreakBefore._('column');
  static const avoidRegion = BreakBefore._('avoid-region');
  static const region = BreakBefore._('region');
  static const inherit = BreakBefore._('inherit');
  static const initial = BreakBefore._('initial');
  static const unset = BreakBefore._('unset');
  static const revert = BreakBefore._('revert');
  static const revertLayer = BreakBefore._('revert-layer');
}
