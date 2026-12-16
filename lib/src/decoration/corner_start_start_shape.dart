part of '../decoration.dart';

final class CornerStartStartShape extends PageDecorationValue {
  const CornerStartStartShape._(super.value) : super._();
  static const round = CornerStartStartShape._('round');
  static const scoop = CornerStartStartShape._('scoop');
  static const bevel = CornerStartStartShape._('bevel');
  static const notch = CornerStartStartShape._('notch');
  static const square = CornerStartStartShape._('square');
  static const squircle = CornerStartStartShape._('squircle');
  static const inherit = CornerStartStartShape._('inherit');
  static const initial = CornerStartStartShape._('initial');
  static const unset = CornerStartStartShape._('unset');
  static const revert = CornerStartStartShape._('revert');
  static const revertLayer = CornerStartStartShape._('revert-layer');
}
