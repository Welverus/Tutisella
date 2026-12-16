part of '../decoration.dart';

final class BorderInlineColor extends PageDecorationValue {
  const BorderInlineColor._(super.value) : super._();
  static const inherit = BorderInlineColor._('inherit');
  static const initial = BorderInlineColor._('initial');
  static const unset = BorderInlineColor._('unset');
  static const revert = BorderInlineColor._('revert');
  static const revertLayer = BorderInlineColor._('revert-layer');
}
