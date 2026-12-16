part of '../decoration.dart';

final class OutlineColor extends PageDecorationValue {
  const OutlineColor._(super.value) : super._();
  static const auto = OutlineColor._('auto');
  static const inherit = OutlineColor._('inherit');
  static const initial = OutlineColor._('initial');
  static const unset = OutlineColor._('unset');
  static const revert = OutlineColor._('revert');
  static const revertLayer = OutlineColor._('revert-layer');
}
