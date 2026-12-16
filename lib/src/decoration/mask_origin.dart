part of '../decoration.dart';

final class MaskOrigin extends PageDecorationValue {
  const MaskOrigin._(super.value) : super._();
  static const contentBox = MaskOrigin._('content-box');
  static const paddingBox = MaskOrigin._('padding-box');
  static const borderBox = MaskOrigin._('border-box');
  static const fillBox = MaskOrigin._('fill-box');
  static const strokeBox = MaskOrigin._('stroke-box');
  static const viewBox = MaskOrigin._('view-box');
  static const inherit = MaskOrigin._('inherit');
  static const initial = MaskOrigin._('initial');
  static const unset = MaskOrigin._('unset');
  static const revert = MaskOrigin._('revert');
  static const revertLayer = MaskOrigin._('revert-layer');
}
