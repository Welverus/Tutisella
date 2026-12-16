part of '../decoration.dart';

final class CornerLeftShape extends PageDecorationValue {
  const CornerLeftShape._(super.value) : super._();
  static const round = CornerLeftShape._('round');
  static const scoop = CornerLeftShape._('scoop');
  static const bevel = CornerLeftShape._('bevel');
  static const notch = CornerLeftShape._('notch');
  static const square = CornerLeftShape._('square');
  static const squircle = CornerLeftShape._('squircle');
  static const inherit = CornerLeftShape._('inherit');
  static const initial = CornerLeftShape._('initial');
  static const unset = CornerLeftShape._('unset');
  static const revert = CornerLeftShape._('revert');
  static const revertLayer = CornerLeftShape._('revert-layer');
}
