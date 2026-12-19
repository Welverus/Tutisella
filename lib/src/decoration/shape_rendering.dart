part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `shape-rendering` style property.
///
/// [🇹🇷] `shape-rendering` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `shape-rendering` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(shapeRendering: ShapeRendering.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
