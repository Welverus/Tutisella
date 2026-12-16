part of '../decoration.dart';

final class AnimationName extends PageDecorationValue {
  const AnimationName._(super.value) : super._();
  static const none = AnimationName._('none');
  static const inherit = AnimationName._('inherit');
  static const initial = AnimationName._('initial');
  static const unset = AnimationName._('unset');
  static const revert = AnimationName._('revert');
  static const revertLayer = AnimationName._('revert-layer');
}
