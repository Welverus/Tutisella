part of '../decoration.dart';

final class FloodOpacity extends PageDecorationValue {
  const FloodOpacity._(super.value) : super._();
  static const inherit = FloodOpacity._('inherit');
  static const initial = FloodOpacity._('initial');
  static const unset = FloodOpacity._('unset');
  static const revert = FloodOpacity._('revert');
  static const revertLayer = FloodOpacity._('revert-layer');

  factory FloodOpacity.number(num value) =>
      FloodOpacity._(_cssNumber(value, max: 1));

  factory FloodOpacity.percent(num value) =>
      FloodOpacity._('${_cssNumber(value, max: 100)}%');
}
