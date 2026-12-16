part of '../decoration.dart';

final class CornerInlineEndShape extends PageDecorationValue {
  const CornerInlineEndShape._(super.value) : super._();
  static const round = CornerInlineEndShape._('round');
  static const scoop = CornerInlineEndShape._('scoop');
  static const bevel = CornerInlineEndShape._('bevel');
  static const notch = CornerInlineEndShape._('notch');
  static const square = CornerInlineEndShape._('square');
  static const squircle = CornerInlineEndShape._('squircle');
  static const inherit = CornerInlineEndShape._('inherit');
  static const initial = CornerInlineEndShape._('initial');
  static const unset = CornerInlineEndShape._('unset');
  static const revert = CornerInlineEndShape._('revert');
  static const revertLayer = CornerInlineEndShape._('revert-layer');
}
