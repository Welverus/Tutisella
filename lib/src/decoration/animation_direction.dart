part of '../decoration.dart';

final class AnimationDirection extends PageDecorationValue {
  const AnimationDirection._(super.value) : super._();
  static const normal = AnimationDirection._('normal');
  static const reverse = AnimationDirection._('reverse');
  static const alternate = AnimationDirection._('alternate');
  static const alternateReverse = AnimationDirection._('alternate-reverse');
  static const inherit = AnimationDirection._('inherit');
  static const initial = AnimationDirection._('initial');
  static const unset = AnimationDirection._('unset');
  static const revert = AnimationDirection._('revert');
  static const revertLayer = AnimationDirection._('revert-layer');
}
