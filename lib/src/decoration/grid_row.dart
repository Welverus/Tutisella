part of '../decoration.dart';

final class GridRow extends PageDecorationValue {
  const GridRow._(super.value) : super._();
  static const auto = GridRow._('auto');
  static const inherit = GridRow._('inherit');
  static const initial = GridRow._('initial');
  static const unset = GridRow._('unset');
  static const revert = GridRow._('revert');
  static const revertLayer = GridRow._('revert-layer');

  factory GridRow.number(int value) =>
      GridRow._(_cssNumber(value, integer: true));
}
