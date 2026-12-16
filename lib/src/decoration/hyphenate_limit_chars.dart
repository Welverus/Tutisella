part of '../decoration.dart';

final class HyphenateLimitChars extends PageDecorationValue {
  const HyphenateLimitChars._(super.value) : super._();
  static const auto = HyphenateLimitChars._('auto');
  static const inherit = HyphenateLimitChars._('inherit');
  static const initial = HyphenateLimitChars._('initial');
  static const unset = HyphenateLimitChars._('unset');
  static const revert = HyphenateLimitChars._('revert');
  static const revertLayer = HyphenateLimitChars._('revert-layer');

  factory HyphenateLimitChars.number(int value) =>
      HyphenateLimitChars._(_cssNumber(value, integer: true));
}
