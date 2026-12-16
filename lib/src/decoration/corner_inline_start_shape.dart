part of '../decoration.dart';

final class CornerInlineStartShape extends PageDecorationValue {
  const CornerInlineStartShape._(super.value) : super._();
  static const round = CornerInlineStartShape._('round');
  static const scoop = CornerInlineStartShape._('scoop');
  static const bevel = CornerInlineStartShape._('bevel');
  static const notch = CornerInlineStartShape._('notch');
  static const square = CornerInlineStartShape._('square');
  static const squircle = CornerInlineStartShape._('squircle');
  static const inherit = CornerInlineStartShape._('inherit');
  static const initial = CornerInlineStartShape._('initial');
  static const unset = CornerInlineStartShape._('unset');
  static const revert = CornerInlineStartShape._('revert');
  static const revertLayer = CornerInlineStartShape._('revert-layer');
}
