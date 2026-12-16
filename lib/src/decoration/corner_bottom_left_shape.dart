part of '../decoration.dart';

final class CornerBottomLeftShape extends PageDecorationValue {
  const CornerBottomLeftShape._(super.value) : super._();
  static const round = CornerBottomLeftShape._('round');
  static const scoop = CornerBottomLeftShape._('scoop');
  static const bevel = CornerBottomLeftShape._('bevel');
  static const notch = CornerBottomLeftShape._('notch');
  static const square = CornerBottomLeftShape._('square');
  static const squircle = CornerBottomLeftShape._('squircle');
  static const inherit = CornerBottomLeftShape._('inherit');
  static const initial = CornerBottomLeftShape._('initial');
  static const unset = CornerBottomLeftShape._('unset');
  static const revert = CornerBottomLeftShape._('revert');
  static const revertLayer = CornerBottomLeftShape._('revert-layer');
}
