part of '../decoration.dart';

final class FillOpacity extends PageDecorationValue {
  const FillOpacity._(super.value) : super._();
  static const inherit = FillOpacity._('inherit');
  static const initial = FillOpacity._('initial');
  static const unset = FillOpacity._('unset');
  static const revert = FillOpacity._('revert');
  static const revertLayer = FillOpacity._('revert-layer');

  factory FillOpacity.number(int value) =>
      FillOpacity._(_cssNumber(value, min: 0, max: 1, integer: true));

  factory FillOpacity.percent(num value) =>
      FillOpacity._('${_cssNumber(value, max: 100)}%');
}
