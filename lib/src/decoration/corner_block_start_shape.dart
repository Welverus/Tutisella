part of '../decoration.dart';

final class CornerBlockStartShape extends PageDecorationValue {
  const CornerBlockStartShape._(super.value) : super._();
  static const round = CornerBlockStartShape._('round');
  static const scoop = CornerBlockStartShape._('scoop');
  static const bevel = CornerBlockStartShape._('bevel');
  static const notch = CornerBlockStartShape._('notch');
  static const square = CornerBlockStartShape._('square');
  static const squircle = CornerBlockStartShape._('squircle');
  static const inherit = CornerBlockStartShape._('inherit');
  static const initial = CornerBlockStartShape._('initial');
  static const unset = CornerBlockStartShape._('unset');
  static const revert = CornerBlockStartShape._('revert');
  static const revertLayer = CornerBlockStartShape._('revert-layer');
}
