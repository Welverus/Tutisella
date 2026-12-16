part of '../decoration.dart';

final class BorderColor extends PageDecorationValue {
  const BorderColor._(super.value) : super._();
  static const inherit = BorderColor._('inherit');
  static const initial = BorderColor._('initial');
  static const unset = BorderColor._('unset');
  static const revert = BorderColor._('revert');
  static const revertLayer = BorderColor._('revert-layer');
}
