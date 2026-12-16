part of '../decoration.dart';

final class Order extends PageDecorationValue {
  const Order._(super.value) : super._();
  static const inherit = Order._('inherit');
  static const initial = Order._('initial');
  static const unset = Order._('unset');
  static const revert = Order._('revert');
  static const revertLayer = Order._('revert-layer');

  factory Order.number(int value) => Order._(_cssNumber(value, integer: true));
}
