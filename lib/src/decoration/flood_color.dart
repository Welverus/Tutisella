part of '../decoration.dart';

final class FloodColor extends PageDecorationValue {
  const FloodColor._(super.value) : super._();
  static const inherit = FloodColor._('inherit');
  static const initial = FloodColor._('initial');
  static const unset = FloodColor._('unset');
  static const revert = FloodColor._('revert');
  static const revertLayer = FloodColor._('revert-layer');
}
