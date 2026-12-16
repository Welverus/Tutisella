part of '../decoration.dart';

final class StrokeOpacity extends PageDecorationValue {
  const StrokeOpacity._(super.value) : super._();
  static const inherit = StrokeOpacity._('inherit');
  static const initial = StrokeOpacity._('initial');
  static const unset = StrokeOpacity._('unset');
  static const revert = StrokeOpacity._('revert');
  static const revertLayer = StrokeOpacity._('revert-layer');

  factory StrokeOpacity.number(num value) =>
      StrokeOpacity._(_cssNumber(value, max: 1));

  factory StrokeOpacity.percent(num value) =>
      StrokeOpacity._('${_cssNumber(value, max: 100)}%');
}
