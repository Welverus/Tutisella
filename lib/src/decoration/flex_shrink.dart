part of '../decoration.dart';

final class FlexShrink extends PageDecorationValue {
  const FlexShrink._(super.value) : super._();
  static const inherit = FlexShrink._('inherit');
  static const initial = FlexShrink._('initial');
  static const unset = FlexShrink._('unset');
  static const revert = FlexShrink._('revert');
  static const revertLayer = FlexShrink._('revert-layer');

  factory FlexShrink.number(num value) => FlexShrink._(_cssNumber(value));
}
