part of '../decoration.dart';

final class FlexGrow extends PageDecorationValue {
  const FlexGrow._(super.value) : super._();
  static const inherit = FlexGrow._('inherit');
  static const initial = FlexGrow._('initial');
  static const unset = FlexGrow._('unset');
  static const revert = FlexGrow._('revert');
  static const revertLayer = FlexGrow._('revert-layer');

  factory FlexGrow.number(num value) => FlexGrow._(_cssNumber(value));
}
