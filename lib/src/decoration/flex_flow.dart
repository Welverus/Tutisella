part of '../decoration.dart';

final class FlexFlow extends PageDecorationValue {
  const FlexFlow._(super.value) : super._();
  static const row = FlexFlow._('row');
  static const rowReverse = FlexFlow._('row-reverse');
  static const column = FlexFlow._('column');
  static const columnReverse = FlexFlow._('column-reverse');
  static const nowrap = FlexFlow._('nowrap');
  static const wrap = FlexFlow._('wrap');
  static const wrapReverse = FlexFlow._('wrap-reverse');
  static const inherit = FlexFlow._('inherit');
  static const initial = FlexFlow._('initial');
  static const unset = FlexFlow._('unset');
  static const revert = FlexFlow._('revert');
  static const revertLayer = FlexFlow._('revert-layer');
}
