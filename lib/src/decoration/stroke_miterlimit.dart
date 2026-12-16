part of '../decoration.dart';

final class StrokeMiterlimit extends PageDecorationValue {
  const StrokeMiterlimit._(super.value) : super._();
  static const inherit = StrokeMiterlimit._('inherit');
  static const initial = StrokeMiterlimit._('initial');
  static const unset = StrokeMiterlimit._('unset');
  static const revert = StrokeMiterlimit._('revert');
  static const revertLayer = StrokeMiterlimit._('revert-layer');

  factory StrokeMiterlimit.number(num value) =>
      StrokeMiterlimit._(_cssNumber(value, min: 1));
}
