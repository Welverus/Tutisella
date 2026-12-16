part of '../decoration.dart';

final class MaskBorderMode extends PageDecorationValue {
  const MaskBorderMode._(super.value) : super._();
  static const luminance = MaskBorderMode._('luminance');
  static const alpha = MaskBorderMode._('alpha');
  static const inherit = MaskBorderMode._('inherit');
  static const initial = MaskBorderMode._('initial');
  static const unset = MaskBorderMode._('unset');
  static const revert = MaskBorderMode._('revert');
  static const revertLayer = MaskBorderMode._('revert-layer');
}
