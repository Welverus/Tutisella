part of '../decoration.dart';

final class FlexWrap extends PageDecorationValue {
  const FlexWrap._(super.value) : super._();
  static const nowrap = FlexWrap._('nowrap');
  static const wrap = FlexWrap._('wrap');
  static const wrapReverse = FlexWrap._('wrap-reverse');
  static const inherit = FlexWrap._('inherit');
  static const initial = FlexWrap._('initial');
  static const unset = FlexWrap._('unset');
  static const revert = FlexWrap._('revert');
  static const revertLayer = FlexWrap._('revert-layer');
}
