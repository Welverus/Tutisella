part of '../decoration.dart';

final class OverscrollBehaviorX extends PageDecorationValue {
  const OverscrollBehaviorX._(super.value) : super._();
  static const contain = OverscrollBehaviorX._('contain');
  static const none = OverscrollBehaviorX._('none');
  static const auto = OverscrollBehaviorX._('auto');
  static const inherit = OverscrollBehaviorX._('inherit');
  static const initial = OverscrollBehaviorX._('initial');
  static const unset = OverscrollBehaviorX._('unset');
  static const revert = OverscrollBehaviorX._('revert');
  static const revertLayer = OverscrollBehaviorX._('revert-layer');
}
