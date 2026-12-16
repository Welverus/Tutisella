part of '../decoration.dart';

final class ImageResolution extends PageDecorationValue {
  const ImageResolution._(super.value) : super._();
  static const fromImage = ImageResolution._('from-image');
  static const inherit = ImageResolution._('inherit');
  static const initial = ImageResolution._('initial');
  static const unset = ImageResolution._('unset');
  static const revert = ImageResolution._('revert');
  static const revertLayer = ImageResolution._('revert-layer');
}
