part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `order` style property.
///
/// [🇹🇷] `order` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `order` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(order: Order.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Order extends PageDecorationValue {
  const Order._(super.value) : super._();
  static const inherit = Order._('inherit');
  static const initial = Order._('initial');
  static const unset = Order._('unset');
  static const revert = Order._('revert');
  static const revertLayer = Order._('revert-layer');

  factory Order.number(int value) => Order._(_cssNumber(value, integer: true));
}
