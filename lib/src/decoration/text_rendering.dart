part of '../decoration.dart';

final class TextRendering extends PageDecorationValue {
  const TextRendering._(super.value) : super._();
  static const auto = TextRendering._('auto');
  static const optimizeSpeed = TextRendering._('optimizeSpeed');
  static const optimizeLegibility = TextRendering._('optimizeLegibility');
  static const geometricPrecision = TextRendering._('geometricPrecision');
  static const inherit = TextRendering._('inherit');
  static const initial = TextRendering._('initial');
  static const unset = TextRendering._('unset');
  static const revert = TextRendering._('revert');
  static const revertLayer = TextRendering._('revert-layer');
}
