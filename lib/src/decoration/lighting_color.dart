part of '../decoration.dart';

final class LightingColor extends PageDecorationValue {
  const LightingColor._(super.value) : super._();
  static const inherit = LightingColor._('inherit');
  static const initial = LightingColor._('initial');
  static const unset = LightingColor._('unset');
  static const revert = LightingColor._('revert');
  static const revertLayer = LightingColor._('revert-layer');
}
