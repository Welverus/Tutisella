part of '../decoration.dart';

final class HyphenateLimitLines extends PageDecorationValue {
  const HyphenateLimitLines._(super.value) : super._();
  static const noLimit = HyphenateLimitLines._('no-limit');
  static const inherit = HyphenateLimitLines._('inherit');
  static const initial = HyphenateLimitLines._('initial');
  static const unset = HyphenateLimitLines._('unset');
  static const revert = HyphenateLimitLines._('revert');
  static const revertLayer = HyphenateLimitLines._('revert-layer');

  factory HyphenateLimitLines.number(int value) =>
      HyphenateLimitLines._(_cssNumber(value, min: 0, integer: true));
}
