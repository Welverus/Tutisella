part of '../decoration.dart';

final class StopOpacity extends PageDecorationValue {
  const StopOpacity._(super.value) : super._();
  static const inherit = StopOpacity._('inherit');
  static const initial = StopOpacity._('initial');
  static const unset = StopOpacity._('unset');
  static const revert = StopOpacity._('revert');
  static const revertLayer = StopOpacity._('revert-layer');

  factory StopOpacity.number(num value) =>
      StopOpacity._(_cssNumber(value, max: 1));

  factory StopOpacity.percent(num value) =>
      StopOpacity._('${_cssNumber(value, max: 100)}%');
}
