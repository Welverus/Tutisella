part of '../decoration.dart';

final class GridArea extends PageDecorationValue {
  const GridArea._(super.value) : super._();
  static const auto = GridArea._('auto');
  static const inherit = GridArea._('inherit');
  static const initial = GridArea._('initial');
  static const unset = GridArea._('unset');
  static const revert = GridArea._('revert');
  static const revertLayer = GridArea._('revert-layer');

  factory GridArea.number(int value) =>
      GridArea._(_cssNumber(value, integer: true));
}
