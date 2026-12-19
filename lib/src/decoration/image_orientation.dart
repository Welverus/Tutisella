part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `image-orientation` style property.
///
/// [🇹🇷] `image-orientation` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `image-orientation` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(imageOrientation: ImageOrientation.fromImage)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ImageOrientation extends PageDecorationValue {
  const ImageOrientation._(super.value) : super._();
  static const fromImage = ImageOrientation._('from-image');
  static const flip = ImageOrientation._('flip');
  static const inherit = ImageOrientation._('inherit');
  static const initial = ImageOrientation._('initial');
  static const unset = ImageOrientation._('unset');
  static const revert = ImageOrientation._('revert');
  static const revertLayer = ImageOrientation._('revert-layer');

  factory ImageOrientation.degrees(num value) =>
      ImageOrientation._('${_cssNumber(value)}deg');

  factory ImageOrientation.radians(num value) =>
      ImageOrientation._('${_cssNumber(value)}rad');

  factory ImageOrientation.turns(num value) =>
      ImageOrientation._('${_cssNumber(value)}turn');
}
