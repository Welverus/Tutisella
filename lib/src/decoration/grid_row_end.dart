part of '../decoration.dart';

final class GridRowEnd extends PageDecorationValue {
  const GridRowEnd._(super.value) : super._();
  static const auto = GridRowEnd._('auto');
  static const inherit = GridRowEnd._('inherit');
  static const initial = GridRowEnd._('initial');
  static const unset = GridRowEnd._('unset');
  static const revert = GridRowEnd._('revert');
  static const revertLayer = GridRowEnd._('revert-layer');

  factory GridRowEnd.number(int value) =>
      GridRowEnd._(_cssNumber(value, integer: true));
}
