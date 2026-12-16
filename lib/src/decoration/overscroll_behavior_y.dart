part of '../decoration.dart';

final class OverscrollBehaviorY extends PageDecorationValue {
  const OverscrollBehaviorY._(super.value) : super._();
  static const contain = OverscrollBehaviorY._('contain');
  static const none = OverscrollBehaviorY._('none');
  static const auto = OverscrollBehaviorY._('auto');
  static const inherit = OverscrollBehaviorY._('inherit');
  static const initial = OverscrollBehaviorY._('initial');
  static const unset = OverscrollBehaviorY._('unset');
  static const revert = OverscrollBehaviorY._('revert');
  static const revertLayer = OverscrollBehaviorY._('revert-layer');
}
