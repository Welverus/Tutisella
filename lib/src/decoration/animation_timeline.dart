part of '../decoration.dart';

final class AnimationTimeline extends PageDecorationValue {
  const AnimationTimeline._(super.value) : super._();
  static const auto = AnimationTimeline._('auto');
  static const none = AnimationTimeline._('none');
  static const inherit = AnimationTimeline._('inherit');
  static const initial = AnimationTimeline._('initial');
  static const unset = AnimationTimeline._('unset');
  static const revert = AnimationTimeline._('revert');
  static const revertLayer = AnimationTimeline._('revert-layer');
}
