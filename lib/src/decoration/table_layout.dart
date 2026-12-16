part of '../decoration.dart';

final class TableLayout extends PageDecorationValue {
  const TableLayout._(super.value) : super._();
  static const auto = TableLayout._('auto');
  static const fixed = TableLayout._('fixed');
  static const inherit = TableLayout._('inherit');
  static const initial = TableLayout._('initial');
  static const unset = TableLayout._('unset');
  static const revert = TableLayout._('revert');
  static const revertLayer = TableLayout._('revert-layer');
}
