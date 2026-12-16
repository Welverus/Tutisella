part of '../decoration.dart';

final class FlexDirection extends PageDecorationValue {
  const FlexDirection._(super.value) : super._();
  static const row = FlexDirection._('row');
  static const rowReverse = FlexDirection._('row-reverse');
  static const column = FlexDirection._('column');
  static const columnReverse = FlexDirection._('column-reverse');
  static const inherit = FlexDirection._('inherit');
  static const initial = FlexDirection._('initial');
  static const unset = FlexDirection._('unset');
  static const revert = FlexDirection._('revert');
  static const revertLayer = FlexDirection._('revert-layer');
}
