part of '../decoration.dart';

final class OverscrollBehaviorInline extends PageDecorationValue {
  const OverscrollBehaviorInline._(super.value) : super._();
  static const contain = OverscrollBehaviorInline._('contain');
  static const none = OverscrollBehaviorInline._('none');
  static const auto = OverscrollBehaviorInline._('auto');
  static const inherit = OverscrollBehaviorInline._('inherit');
  static const initial = OverscrollBehaviorInline._('initial');
  static const unset = OverscrollBehaviorInline._('unset');
  static const revert = OverscrollBehaviorInline._('revert');
  static const revertLayer = OverscrollBehaviorInline._('revert-layer');
}
