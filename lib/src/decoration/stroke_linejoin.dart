part of '../decoration.dart';

final class StrokeLinejoin extends PageDecorationValue {
  const StrokeLinejoin._(super.value) : super._();
  static const miter = StrokeLinejoin._('miter');
  static const round = StrokeLinejoin._('round');
  static const bevel = StrokeLinejoin._('bevel');
  static const inherit = StrokeLinejoin._('inherit');
  static const initial = StrokeLinejoin._('initial');
  static const unset = StrokeLinejoin._('unset');
  static const revert = StrokeLinejoin._('revert');
  static const revertLayer = StrokeLinejoin._('revert-layer');
}
