part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stroke-linejoin` style property.
///
/// [🇹🇷] `stroke-linejoin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stroke-linejoin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(strokeLinejoin: StrokeLinejoin.miter)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class StrokeLinejoin extends PageDecorationValue {
  const StrokeLinejoin._(super.value) : super._();
  static const miter = StrokeLinejoin._('miter');
  static const round = StrokeLinejoin._('round');
  static const bevel = StrokeLinejoin._('bevel');
  static const inherit = StrokeLinejoin._('inherit');
  static const initial = StrokeLinejoin._('initial');
  static const unset = StrokeLinejoin._('unset');
  static const revert = StrokeLinejoin._('revert');
  static const revertLayer = StrokeLinejoin._('revert-layer');
}
