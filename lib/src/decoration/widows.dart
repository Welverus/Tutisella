part of '../decoration.dart';

final class Widows extends PageDecorationValue {
  const Widows._(super.value) : super._();
  static const inherit = Widows._('inherit');
  static const initial = Widows._('initial');
  static const unset = Widows._('unset');
  static const revert = Widows._('revert');
  static const revertLayer = Widows._('revert-layer');

  factory Widows.number(int value) =>
      Widows._(_cssNumber(value, integer: true));
}
