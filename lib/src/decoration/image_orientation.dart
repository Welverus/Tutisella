part of '../decoration.dart';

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
