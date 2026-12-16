part of '../decoration.dart';

final class ShapeImageThreshold extends PageDecorationValue {
  const ShapeImageThreshold._(super.value) : super._();
  static const inherit = ShapeImageThreshold._('inherit');
  static const initial = ShapeImageThreshold._('initial');
  static const unset = ShapeImageThreshold._('unset');
  static const revert = ShapeImageThreshold._('revert');
  static const revertLayer = ShapeImageThreshold._('revert-layer');

  factory ShapeImageThreshold.number(num value) =>
      ShapeImageThreshold._(_cssNumber(value, max: 1));

  factory ShapeImageThreshold.percent(num value) =>
      ShapeImageThreshold._('${_cssNumber(value, max: 100)}%');
}
