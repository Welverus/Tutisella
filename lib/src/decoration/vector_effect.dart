part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `vector-effect` style property.
///
/// [🇹🇷] `vector-effect` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `vector-effect` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(vectorEffect: VectorEffect.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class VectorEffect extends PageDecorationValue {
  const VectorEffect._(super.value) : super._();
  static const none = VectorEffect._('none');
  static const nonScalingStroke = VectorEffect._('non-scaling-stroke');
  static const nonScalingSize = VectorEffect._('non-scaling-size');
  static const nonRotation = VectorEffect._('non-rotation');
  static const fixedPosition = VectorEffect._('fixed-position');
  static const inherit = VectorEffect._('inherit');
  static const initial = VectorEffect._('initial');
  static const unset = VectorEffect._('unset');
  static const revert = VectorEffect._('revert');
  static const revertLayer = VectorEffect._('revert-layer');
}
