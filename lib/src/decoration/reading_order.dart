part of '../decoration.dart';

final class ReadingOrder extends PageDecorationValue {
  const ReadingOrder._(super.value) : super._();
  static const inherit = ReadingOrder._('inherit');
  static const initial = ReadingOrder._('initial');
  static const unset = ReadingOrder._('unset');
  static const revert = ReadingOrder._('revert');
  static const revertLayer = ReadingOrder._('revert-layer');

  factory ReadingOrder.number(int value) =>
      ReadingOrder._(_cssNumber(value, integer: true));
}
