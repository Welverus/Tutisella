part of '../decoration.dart';

final class GridColumn extends PageDecorationValue {
  const GridColumn._(super.value) : super._();
  static const auto = GridColumn._('auto');
  static const inherit = GridColumn._('inherit');
  static const initial = GridColumn._('initial');
  static const unset = GridColumn._('unset');
  static const revert = GridColumn._('revert');
  static const revertLayer = GridColumn._('revert-layer');

  factory GridColumn.number(int value) =>
      GridColumn._(_cssNumber(value, integer: true));
}
