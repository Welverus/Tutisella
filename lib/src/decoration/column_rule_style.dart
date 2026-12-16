part of '../decoration.dart';

final class ColumnRuleStyle extends PageDecorationValue {
  const ColumnRuleStyle._(super.value) : super._();
  static const none = ColumnRuleStyle._('none');
  static const hidden = ColumnRuleStyle._('hidden');
  static const dotted = ColumnRuleStyle._('dotted');
  static const dashed = ColumnRuleStyle._('dashed');
  static const solid = ColumnRuleStyle._('solid');
  static const double = ColumnRuleStyle._('double');
  static const groove = ColumnRuleStyle._('groove');
  static const ridge = ColumnRuleStyle._('ridge');
  static const inset = ColumnRuleStyle._('inset');
  static const outset = ColumnRuleStyle._('outset');
  static const inherit = ColumnRuleStyle._('inherit');
  static const initial = ColumnRuleStyle._('initial');
  static const unset = ColumnRuleStyle._('unset');
  static const revert = ColumnRuleStyle._('revert');
  static const revertLayer = ColumnRuleStyle._('revert-layer');
}
