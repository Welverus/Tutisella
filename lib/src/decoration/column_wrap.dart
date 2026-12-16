part of '../decoration.dart';

final class ColumnWrap extends PageDecorationValue {
  const ColumnWrap._(super.value) : super._();
  static const auto = ColumnWrap._('auto');
  static const nowrap = ColumnWrap._('nowrap');
  static const wrap = ColumnWrap._('wrap');
  static const inherit = ColumnWrap._('inherit');
  static const initial = ColumnWrap._('initial');
  static const unset = ColumnWrap._('unset');
  static const revert = ColumnWrap._('revert');
  static const revertLayer = ColumnWrap._('revert-layer');
}
