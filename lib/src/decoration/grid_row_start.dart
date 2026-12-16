part of '../decoration.dart';

final class GridRowStart extends PageDecorationValue {
  const GridRowStart._(super.value) : super._();
  static const auto = GridRowStart._('auto');
  static const inherit = GridRowStart._('inherit');
  static const initial = GridRowStart._('initial');
  static const unset = GridRowStart._('unset');
  static const revert = GridRowStart._('revert');
  static const revertLayer = GridRowStart._('revert-layer');

  factory GridRowStart.number(int value) =>
      GridRowStart._(_cssNumber(value, integer: true));
}
