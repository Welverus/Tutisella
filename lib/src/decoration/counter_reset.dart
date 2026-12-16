part of '../decoration.dart';

final class CounterReset extends PageDecorationValue {
  const CounterReset._(super.value) : super._();
  static const none = CounterReset._('none');
  static const inherit = CounterReset._('inherit');
  static const initial = CounterReset._('initial');
  static const unset = CounterReset._('unset');
  static const revert = CounterReset._('revert');
  static const revertLayer = CounterReset._('revert-layer');
}
