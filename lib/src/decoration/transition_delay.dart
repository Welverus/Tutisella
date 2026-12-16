part of '../decoration.dart';

final class TransitionDelay extends PageDecorationValue {
  const TransitionDelay._(super.value) : super._();
  static const inherit = TransitionDelay._('inherit');
  static const initial = TransitionDelay._('initial');
  static const unset = TransitionDelay._('unset');
  static const revert = TransitionDelay._('revert');
  static const revertLayer = TransitionDelay._('revert-layer');

  factory TransitionDelay.seconds(num value) =>
      TransitionDelay._('${_cssNumber(value)}s');

  factory TransitionDelay.milliseconds(num value) =>
      TransitionDelay._('${_cssNumber(value)}ms');
}
