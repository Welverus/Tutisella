part of '../decoration.dart';

final class CornerBlockEndShape extends PageDecorationValue {
  const CornerBlockEndShape._(super.value) : super._();
  static const round = CornerBlockEndShape._('round');
  static const scoop = CornerBlockEndShape._('scoop');
  static const bevel = CornerBlockEndShape._('bevel');
  static const notch = CornerBlockEndShape._('notch');
  static const square = CornerBlockEndShape._('square');
  static const squircle = CornerBlockEndShape._('squircle');
  static const inherit = CornerBlockEndShape._('inherit');
  static const initial = CornerBlockEndShape._('initial');
  static const unset = CornerBlockEndShape._('unset');
  static const revert = CornerBlockEndShape._('revert');
  static const revertLayer = CornerBlockEndShape._('revert-layer');
}
