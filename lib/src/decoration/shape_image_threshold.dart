part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `shape-image-threshold` style property.
///
/// [🇹🇷] `shape-image-threshold` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `shape-image-threshold` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(shapeImageThreshold: ShapeImageThreshold.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ShapeImageThreshold extends PageDecorationValue {
  const ShapeImageThreshold._(super.value) : super._();
  static const inherit = ShapeImageThreshold._('inherit');
  static const initial = ShapeImageThreshold._('initial');
  static const unset = ShapeImageThreshold._('unset');
  static const revert = ShapeImageThreshold._('revert');
  static const revertLayer = ShapeImageThreshold._('revert-layer');

  factory ShapeImageThreshold.number(num value) =>
      ShapeImageThreshold._(_cssNumber(value, max: 1));

  factory ShapeImageThreshold.percent(num value) =>
      ShapeImageThreshold._('${_cssNumber(value, max: 100)}%');
}
