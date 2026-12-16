part of '../decoration.dart';

final class GridColumnEnd extends PageDecorationValue {
  const GridColumnEnd._(super.value) : super._();
  static const auto = GridColumnEnd._('auto');
  static const inherit = GridColumnEnd._('inherit');
  static const initial = GridColumnEnd._('initial');
  static const unset = GridColumnEnd._('unset');
  static const revert = GridColumnEnd._('revert');
  static const revertLayer = GridColumnEnd._('revert-layer');

  factory GridColumnEnd.number(int value) =>
      GridColumnEnd._(_cssNumber(value, integer: true));
}
