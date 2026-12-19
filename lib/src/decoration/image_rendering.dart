part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `image-rendering` style property.
///
/// [🇹🇷] `image-rendering` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `image-rendering` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(imageRendering: ImageRendering.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ImageRendering extends PageDecorationValue {
  const ImageRendering._(super.value) : super._();
  static const auto = ImageRendering._('auto');
  static const crispEdges = ImageRendering._('crisp-edges');
  static const pixelated = ImageRendering._('pixelated');
  static const smooth = ImageRendering._('smooth');
  static const optimizeSpeed = ImageRendering._('optimizeSpeed');
  static const optimizeQuality = ImageRendering._('optimizeQuality');
  static const optimizeContrast = ImageRendering._('optimize-contrast');
  static const inherit = ImageRendering._('inherit');
  static const initial = ImageRendering._('initial');
  static const unset = ImageRendering._('unset');
  static const revert = ImageRendering._('revert');
  static const revertLayer = ImageRendering._('revert-layer');
}
