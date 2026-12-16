part of '../decoration.dart';

final class ScrollTargetGroup extends PageDecorationValue {
  const ScrollTargetGroup._(super.value) : super._();
  static const none = ScrollTargetGroup._('none');
  static const auto = ScrollTargetGroup._('auto');
  static const inherit = ScrollTargetGroup._('inherit');
  static const initial = ScrollTargetGroup._('initial');
  static const unset = ScrollTargetGroup._('unset');
  static const revert = ScrollTargetGroup._('revert');
  static const revertLayer = ScrollTargetGroup._('revert-layer');
}
