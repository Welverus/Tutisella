part of '../decoration.dart';

final class MaskType extends PageDecorationValue {
  const MaskType._(super.value) : super._();
  static const luminance = MaskType._('luminance');
  static const alpha = MaskType._('alpha');
  static const inherit = MaskType._('inherit');
  static const initial = MaskType._('initial');
  static const unset = MaskType._('unset');
  static const revert = MaskType._('revert');
  static const revertLayer = MaskType._('revert-layer');
}
