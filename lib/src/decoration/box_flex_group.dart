part of '../decoration.dart';

final class BoxFlexGroup extends PageDecorationValue {
  const BoxFlexGroup._(super.value) : super._();
  static const inherit = BoxFlexGroup._('inherit');
  static const initial = BoxFlexGroup._('initial');
  static const unset = BoxFlexGroup._('unset');
  static const revert = BoxFlexGroup._('revert');
  static const revertLayer = BoxFlexGroup._('revert-layer');

  factory BoxFlexGroup.number(int value) =>
      BoxFlexGroup._(_cssNumber(value, integer: true));
}
