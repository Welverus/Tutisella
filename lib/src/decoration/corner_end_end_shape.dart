part of '../decoration.dart';

final class CornerEndEndShape extends PageDecorationValue {
  const CornerEndEndShape._(super.value) : super._();
  static const round = CornerEndEndShape._('round');
  static const scoop = CornerEndEndShape._('scoop');
  static const bevel = CornerEndEndShape._('bevel');
  static const notch = CornerEndEndShape._('notch');
  static const square = CornerEndEndShape._('square');
  static const squircle = CornerEndEndShape._('squircle');
  static const inherit = CornerEndEndShape._('inherit');
  static const initial = CornerEndEndShape._('initial');
  static const unset = CornerEndEndShape._('unset');
  static const revert = CornerEndEndShape._('revert');
  static const revertLayer = CornerEndEndShape._('revert-layer');
}
