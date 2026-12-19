part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transform-box` style property.
///
/// [🇹🇷] `transform-box` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transform-box` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transformBox: TransformBox.contentBox)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TransformBox extends PageDecorationValue {
  const TransformBox._(super.value) : super._();
  static const contentBox = TransformBox._('content-box');
  static const borderBox = TransformBox._('border-box');
  static const fillBox = TransformBox._('fill-box');
  static const strokeBox = TransformBox._('stroke-box');
  static const viewBox = TransformBox._('view-box');
  static const inherit = TransformBox._('inherit');
  static const initial = TransformBox._('initial');
  static const unset = TransformBox._('unset');
  static const revert = TransformBox._('revert');
  static const revertLayer = TransformBox._('revert-layer');
}
