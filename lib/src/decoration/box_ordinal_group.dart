part of '../decoration.dart';

final class BoxOrdinalGroup extends PageDecorationValue {
  const BoxOrdinalGroup._(super.value) : super._();
  static const inherit = BoxOrdinalGroup._('inherit');
  static const initial = BoxOrdinalGroup._('initial');
  static const unset = BoxOrdinalGroup._('unset');
  static const revert = BoxOrdinalGroup._('revert');
  static const revertLayer = BoxOrdinalGroup._('revert-layer');

  factory BoxOrdinalGroup.number(int value) =>
      BoxOrdinalGroup._(_cssNumber(value, integer: true));
}
