part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `interpolate-size` style property.
///
/// [🇹🇷] `interpolate-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `interpolate-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(interpolateSize: InterpolateSize.numericOnly)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InterpolateSize extends PageDecorationValue {
  const InterpolateSize._(super.value) : super._();
  static const numericOnly = InterpolateSize._('numeric-only');
  static const allowKeywords = InterpolateSize._('allow-keywords');
  static const inherit = InterpolateSize._('inherit');
  static const initial = InterpolateSize._('initial');
  static const unset = InterpolateSize._('unset');
  static const revert = InterpolateSize._('revert');
  static const revertLayer = InterpolateSize._('revert-layer');
}
