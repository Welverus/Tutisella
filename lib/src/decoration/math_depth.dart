part of '../decoration.dart';

final class MathDepth extends PageDecorationValue {
  const MathDepth._(super.value) : super._();
  static const autoAdd = MathDepth._('auto-add');
  static const inherit = MathDepth._('inherit');
  static const initial = MathDepth._('initial');
  static const unset = MathDepth._('unset');
  static const revert = MathDepth._('revert');
  static const revertLayer = MathDepth._('revert-layer');

  factory MathDepth.number(int value) =>
      MathDepth._(_cssNumber(value, integer: true));
}
