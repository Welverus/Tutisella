part of '../decoration.dart';

final class BorderBottomColor extends PageDecorationValue {
  const BorderBottomColor._(super.value) : super._();
  static const inherit = BorderBottomColor._('inherit');
  static const initial = BorderBottomColor._('initial');
  static const unset = BorderBottomColor._('unset');
  static const revert = BorderBottomColor._('revert');
  static const revertLayer = BorderBottomColor._('revert-layer');
}
