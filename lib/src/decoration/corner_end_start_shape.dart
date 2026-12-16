part of '../decoration.dart';

final class CornerEndStartShape extends PageDecorationValue {
  const CornerEndStartShape._(super.value) : super._();
  static const round = CornerEndStartShape._('round');
  static const scoop = CornerEndStartShape._('scoop');
  static const bevel = CornerEndStartShape._('bevel');
  static const notch = CornerEndStartShape._('notch');
  static const square = CornerEndStartShape._('square');
  static const squircle = CornerEndStartShape._('squircle');
  static const inherit = CornerEndStartShape._('inherit');
  static const initial = CornerEndStartShape._('initial');
  static const unset = CornerEndStartShape._('unset');
  static const revert = CornerEndStartShape._('revert');
  static const revertLayer = CornerEndStartShape._('revert-layer');
}
