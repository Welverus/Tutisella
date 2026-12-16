part of '../decoration.dart';

final class StopColor extends PageDecorationValue {
  const StopColor._(super.value) : super._();
  static const inherit = StopColor._('inherit');
  static const initial = StopColor._('initial');
  static const unset = StopColor._('unset');
  static const revert = StopColor._('revert');
  static const revertLayer = StopColor._('revert-layer');
}
