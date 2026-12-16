part of '../decoration.dart';

final class CornerStartEndShape extends PageDecorationValue {
  const CornerStartEndShape._(super.value) : super._();
  static const round = CornerStartEndShape._('round');
  static const scoop = CornerStartEndShape._('scoop');
  static const bevel = CornerStartEndShape._('bevel');
  static const notch = CornerStartEndShape._('notch');
  static const square = CornerStartEndShape._('square');
  static const squircle = CornerStartEndShape._('squircle');
  static const inherit = CornerStartEndShape._('inherit');
  static const initial = CornerStartEndShape._('initial');
  static const unset = CornerStartEndShape._('unset');
  static const revert = CornerStartEndShape._('revert');
  static const revertLayer = CornerStartEndShape._('revert-layer');
}
