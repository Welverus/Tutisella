part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `image-resolution` style property.
///
/// [🇹🇷] `image-resolution` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `image-resolution` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(imageResolution: ImageResolution.fromImage)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ImageResolution extends PageDecorationValue {
  const ImageResolution._(super.value) : super._();
  static const fromImage = ImageResolution._('from-image');
  static const inherit = ImageResolution._('inherit');
  static const initial = ImageResolution._('initial');
  static const unset = ImageResolution._('unset');
  static const revert = ImageResolution._('revert');
  static const revertLayer = ImageResolution._('revert-layer');
}
