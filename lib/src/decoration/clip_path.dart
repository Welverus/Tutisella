part of '../decoration.dart';

final class ClipPath extends PageDecorationValue {
  const ClipPath._(super.value) : super._();
  static const contentBox = ClipPath._('content-box');
  static const paddingBox = ClipPath._('padding-box');
  static const borderBox = ClipPath._('border-box');
  static const marginBox = ClipPath._('margin-box');
  static const fillBox = ClipPath._('fill-box');
  static const strokeBox = ClipPath._('stroke-box');
  static const viewBox = ClipPath._('view-box');
  static const none = ClipPath._('none');
  static const inherit = ClipPath._('inherit');
  static const initial = ClipPath._('initial');
  static const unset = ClipPath._('unset');
  static const revert = ClipPath._('revert');
  static const revertLayer = ClipPath._('revert-layer');

  factory ClipPath.url(String url) => ClipPath._(_cssUrl(url));
}
