part of '../decoration.dart';

final class GridColumnStart extends PageDecorationValue {
  const GridColumnStart._(super.value) : super._();
  static const auto = GridColumnStart._('auto');
  static const inherit = GridColumnStart._('inherit');
  static const initial = GridColumnStart._('initial');
  static const unset = GridColumnStart._('unset');
  static const revert = GridColumnStart._('revert');
  static const revertLayer = GridColumnStart._('revert-layer');

  factory GridColumnStart.number(int value) =>
      GridColumnStart._(_cssNumber(value, integer: true));
}
