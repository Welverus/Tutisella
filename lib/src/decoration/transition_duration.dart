part of '../decoration.dart';

final class TransitionDuration extends PageDecorationValue {
  const TransitionDuration._(super.value) : super._();
  static const inherit = TransitionDuration._('inherit');
  static const initial = TransitionDuration._('initial');
  static const unset = TransitionDuration._('unset');
  static const revert = TransitionDuration._('revert');
  static const revertLayer = TransitionDuration._('revert-layer');

  factory TransitionDuration.seconds(num value) =>
      TransitionDuration._('${_cssNumber(value, min: 0)}s');

  factory TransitionDuration.milliseconds(num value) =>
      TransitionDuration._('${_cssNumber(value, min: 0)}ms');
}
