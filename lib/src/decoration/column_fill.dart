part of '../decoration.dart';

final class ColumnFill extends PageDecorationValue {
  const ColumnFill._(super.value) : super._();
  static const auto = ColumnFill._('auto');
  static const balance = ColumnFill._('balance');
  static const inherit = ColumnFill._('inherit');
  static const initial = ColumnFill._('initial');
  static const unset = ColumnFill._('unset');
  static const revert = ColumnFill._('revert');
  static const revertLayer = ColumnFill._('revert-layer');
}
