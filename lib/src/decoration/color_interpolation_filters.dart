part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `color-interpolation-filters` style property.
///
/// [🇹🇷] `color-interpolation-filters` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `color-interpolation-filters` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(colorInterpolationFilters: ColorInterpolationFilters.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColorInterpolationFilters extends PageDecorationValue {
  const ColorInterpolationFilters._(super.value) : super._();
  static const auto = ColorInterpolationFilters._('auto');
  static const sRGB = ColorInterpolationFilters._('sRGB');
  static const linearRGB = ColorInterpolationFilters._('linearRGB');
  static const inherit = ColorInterpolationFilters._('inherit');
  static const initial = ColorInterpolationFilters._('initial');
  static const unset = ColorInterpolationFilters._('unset');
  static const revert = ColorInterpolationFilters._('revert');
  static const revertLayer = ColorInterpolationFilters._('revert-layer');
}
