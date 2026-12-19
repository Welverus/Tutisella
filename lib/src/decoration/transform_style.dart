part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transform-style` style property.
///
/// [🇹🇷] `transform-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transform-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transformStyle: TransformStyle.flat)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TransformStyle extends PageDecorationValue {
  const TransformStyle._(super.value) : super._();
  static const flat = TransformStyle._('flat');
  static const preserve3d = TransformStyle._('preserve-3d');
  static const inherit = TransformStyle._('inherit');
  static const initial = TransformStyle._('initial');
  static const unset = TransformStyle._('unset');
  static const revert = TransformStyle._('revert');
  static const revertLayer = TransformStyle._('revert-layer');
}
