part of '../decoration.dart';

final class CornerBottomShape extends PageDecorationValue {
  const CornerBottomShape._(super.value) : super._();
  static const round = CornerBottomShape._('round');
  static const scoop = CornerBottomShape._('scoop');
  static const bevel = CornerBottomShape._('bevel');
  static const notch = CornerBottomShape._('notch');
  static const square = CornerBottomShape._('square');
  static const squircle = CornerBottomShape._('squircle');
  static const inherit = CornerBottomShape._('inherit');
  static const initial = CornerBottomShape._('initial');
  static const unset = CornerBottomShape._('unset');
  static const revert = CornerBottomShape._('revert');
  static const revertLayer = CornerBottomShape._('revert-layer');
}
