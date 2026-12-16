part of '../decoration.dart';

final class ColumnCount extends PageDecorationValue {
  const ColumnCount._(super.value) : super._();
  static const auto = ColumnCount._('auto');
  static const inherit = ColumnCount._('inherit');
  static const initial = ColumnCount._('initial');
  static const unset = ColumnCount._('unset');
  static const revert = ColumnCount._('revert');
  static const revertLayer = ColumnCount._('revert-layer');

  factory ColumnCount.number(int value) =>
      ColumnCount._(_cssNumber(value, integer: true));
}
