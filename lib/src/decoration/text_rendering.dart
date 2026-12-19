part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-rendering` style property.
///
/// [🇹🇷] `text-rendering` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-rendering` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textRendering: TextRendering.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
