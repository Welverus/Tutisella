part of '../decoration.dart';

final class CounterSet extends PageDecorationValue {
  const CounterSet._(super.value) : super._();
  static const none = CounterSet._('none');
  static const inherit = CounterSet._('inherit');
  static const initial = CounterSet._('initial');
  static const unset = CounterSet._('unset');
  static const revert = CounterSet._('revert');
  static const revertLayer = CounterSet._('revert-layer');
}
