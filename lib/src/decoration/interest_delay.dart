part of '../decoration.dart';

final class InterestDelay extends PageDecorationValue {
  const InterestDelay._(super.value) : super._();
  static const normal = InterestDelay._('normal');
  static const inherit = InterestDelay._('inherit');
  static const initial = InterestDelay._('initial');
  static const unset = InterestDelay._('unset');
  static const revert = InterestDelay._('revert');
  static const revertLayer = InterestDelay._('revert-layer');

  factory InterestDelay.seconds(num value) =>
      InterestDelay._('${_cssNumber(value)}s');

  factory InterestDelay.milliseconds(num value) =>
      InterestDelay._('${_cssNumber(value)}ms');
}
