part of '../decoration.dart';

final class ShapeOutside extends PageDecorationValue {
  const ShapeOutside._(super.value) : super._();
  static const none = ShapeOutside._('none');
  static const contentBox = ShapeOutside._('content-box');
  static const paddingBox = ShapeOutside._('padding-box');
  static const borderBox = ShapeOutside._('border-box');
  static const marginBox = ShapeOutside._('margin-box');
  static const inherit = ShapeOutside._('inherit');
  static const initial = ShapeOutside._('initial');
  static const unset = ShapeOutside._('unset');
  static const revert = ShapeOutside._('revert');
  static const revertLayer = ShapeOutside._('revert-layer');

  factory ShapeOutside.url(String url) => ShapeOutside._(_cssUrl(url));
}
