part of '../decoration.dart';

final class CounterIncrement extends PageDecorationValue {
  const CounterIncrement._(super.value) : super._();
  static const none = CounterIncrement._('none');
  static const inherit = CounterIncrement._('inherit');
  static const initial = CounterIncrement._('initial');
  static const unset = CounterIncrement._('unset');
  static const revert = CounterIncrement._('revert');
  static const revertLayer = CounterIncrement._('revert-layer');
}
