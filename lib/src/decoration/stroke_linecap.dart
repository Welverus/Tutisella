part of '../decoration.dart';

final class StrokeLinecap extends PageDecorationValue {
  const StrokeLinecap._(super.value) : super._();
  static const butt = StrokeLinecap._('butt');
  static const round = StrokeLinecap._('round');
  static const square = StrokeLinecap._('square');
  static const inherit = StrokeLinecap._('inherit');
  static const initial = StrokeLinecap._('initial');
  static const unset = StrokeLinecap._('unset');
  static const revert = StrokeLinecap._('revert');
  static const revertLayer = StrokeLinecap._('revert-layer');
}
