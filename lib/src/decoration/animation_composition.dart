part of '../decoration.dart';

final class AnimationComposition extends PageDecorationValue {
  const AnimationComposition._(super.value) : super._();
  static const replace = AnimationComposition._('replace');
  static const add = AnimationComposition._('add');
  static const accumulate = AnimationComposition._('accumulate');
  static const inherit = AnimationComposition._('inherit');
  static const initial = AnimationComposition._('initial');
  static const unset = AnimationComposition._('unset');
  static const revert = AnimationComposition._('revert');
  static const revertLayer = AnimationComposition._('revert-layer');
}
