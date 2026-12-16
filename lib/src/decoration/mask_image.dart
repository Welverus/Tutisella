part of '../decoration.dart';

final class MaskImage extends PageDecorationValue {
  const MaskImage._(super.value) : super._();
  static const none = MaskImage._('none');
  static const inherit = MaskImage._('inherit');
  static const initial = MaskImage._('initial');
  static const unset = MaskImage._('unset');
  static const revert = MaskImage._('revert');
  static const revertLayer = MaskImage._('revert-layer');

  factory MaskImage.url(String url) => MaskImage._(_cssUrl(url));
}
