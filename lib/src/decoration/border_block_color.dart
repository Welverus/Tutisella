part of '../decoration.dart';

final class BorderBlockColor extends PageDecorationValue {
  const BorderBlockColor._(super.value) : super._();
  static const inherit = BorderBlockColor._('inherit');
  static const initial = BorderBlockColor._('initial');
  static const unset = BorderBlockColor._('unset');
  static const revert = BorderBlockColor._('revert');
  static const revertLayer = BorderBlockColor._('revert-layer');
}
