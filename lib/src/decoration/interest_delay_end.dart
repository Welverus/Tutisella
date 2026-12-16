part of '../decoration.dart';

final class InterestDelayEnd extends PageDecorationValue {
  const InterestDelayEnd._(super.value) : super._();
  static const normal = InterestDelayEnd._('normal');
  static const inherit = InterestDelayEnd._('inherit');
  static const initial = InterestDelayEnd._('initial');
  static const unset = InterestDelayEnd._('unset');
  static const revert = InterestDelayEnd._('revert');
  static const revertLayer = InterestDelayEnd._('revert-layer');

  factory InterestDelayEnd.seconds(num value) =>
      InterestDelayEnd._('${_cssNumber(value)}s');

  factory InterestDelayEnd.milliseconds(num value) =>
      InterestDelayEnd._('${_cssNumber(value)}ms');
}
