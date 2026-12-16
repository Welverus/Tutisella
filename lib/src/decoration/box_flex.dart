part of '../decoration.dart';

final class BoxFlex extends PageDecorationValue {
  const BoxFlex._(super.value) : super._();
  static const inherit = BoxFlex._('inherit');
  static const initial = BoxFlex._('initial');
  static const unset = BoxFlex._('unset');
  static const revert = BoxFlex._('revert');
  static const revertLayer = BoxFlex._('revert-layer');

  factory BoxFlex.number(num value) => BoxFlex._(_cssNumber(value));
}
