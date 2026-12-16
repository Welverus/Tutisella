part of '../decoration.dart';

final class OverscrollBehaviorBlock extends PageDecorationValue {
  const OverscrollBehaviorBlock._(super.value) : super._();
  static const contain = OverscrollBehaviorBlock._('contain');
  static const none = OverscrollBehaviorBlock._('none');
  static const auto = OverscrollBehaviorBlock._('auto');
  static const inherit = OverscrollBehaviorBlock._('inherit');
  static const initial = OverscrollBehaviorBlock._('initial');
  static const unset = OverscrollBehaviorBlock._('unset');
  static const revert = OverscrollBehaviorBlock._('revert');
  static const revertLayer = OverscrollBehaviorBlock._('revert-layer');
}
