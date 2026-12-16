part of '../decoration.dart';

final class AnimationIterationCount extends PageDecorationValue {
  const AnimationIterationCount._(super.value) : super._();
  static const infinite = AnimationIterationCount._('infinite');
  static const inherit = AnimationIterationCount._('inherit');
  static const initial = AnimationIterationCount._('initial');
  static const unset = AnimationIterationCount._('unset');
  static const revert = AnimationIterationCount._('revert');
  static const revertLayer = AnimationIterationCount._('revert-layer');

  factory AnimationIterationCount.number(num value) =>
      AnimationIterationCount._(_cssNumber(value));
}
