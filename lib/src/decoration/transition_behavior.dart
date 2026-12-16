part of '../decoration.dart';

final class TransitionBehavior extends PageDecorationValue {
  const TransitionBehavior._(super.value) : super._();
  static const normal = TransitionBehavior._('normal');
  static const allowDiscrete = TransitionBehavior._('allow-discrete');
  static const inherit = TransitionBehavior._('inherit');
  static const initial = TransitionBehavior._('initial');
  static const unset = TransitionBehavior._('unset');
  static const revert = TransitionBehavior._('revert');
  static const revertLayer = TransitionBehavior._('revert-layer');
}
