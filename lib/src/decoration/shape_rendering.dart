part of '../decoration.dart';

final class ShapeRendering extends PageDecorationValue {
  const ShapeRendering._(super.value) : super._();
  static const auto = ShapeRendering._('auto');
  static const optimizeSpeed = ShapeRendering._('optimizeSpeed');
  static const crispEdges = ShapeRendering._('crispEdges');
  static const geometricPrecision = ShapeRendering._('geometricPrecision');
  static const inherit = ShapeRendering._('inherit');
  static const initial = ShapeRendering._('initial');
  static const unset = ShapeRendering._('unset');
  static const revert = ShapeRendering._('revert');
  static const revertLayer = ShapeRendering._('revert-layer');
}
