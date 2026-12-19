part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stroke-linecap` style property.
///
/// [🇹🇷] `stroke-linecap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stroke-linecap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(strokeLinecap: StrokeLinecap.butt)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StrokeLinecap extends PageDecorationValue {
  const StrokeLinecap._(super.value) : super._();
  static const butt = StrokeLinecap._('butt');
  static const round = StrokeLinecap._('round');
  static const square = StrokeLinecap._('square');
  static const inherit = StrokeLinecap._('inherit');
  static const initial = StrokeLinecap._('initial');
  static const unset = StrokeLinecap._('unset');
  static const revert = StrokeLinecap._('revert');
  static const revertLayer = StrokeLinecap._('revert-layer');
}
