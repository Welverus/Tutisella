part of '../decoration.dart';

final class AnimationFillMode extends PageDecorationValue {
  const AnimationFillMode._(super.value) : super._();
  static const none = AnimationFillMode._('none');
  static const forwards = AnimationFillMode._('forwards');
  static const backwards = AnimationFillMode._('backwards');
  static const both = AnimationFillMode._('both');
  static const inherit = AnimationFillMode._('inherit');
  static const initial = AnimationFillMode._('initial');
  static const unset = AnimationFillMode._('unset');
  static const revert = AnimationFillMode._('revert');
  static const revertLayer = AnimationFillMode._('revert-layer');
}
