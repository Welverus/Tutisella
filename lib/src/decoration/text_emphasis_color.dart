part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-emphasis-color` style property.
///
/// [🇹🇷] `text-emphasis-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-emphasis-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textEmphasisColor: TextEmphasisColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextEmphasisColor extends PageDecorationValue {
  const TextEmphasisColor._(super.value) : super._();
  static const inherit = TextEmphasisColor._('inherit');
  static const initial = TextEmphasisColor._('initial');
  static const unset = TextEmphasisColor._('unset');
  static const revert = TextEmphasisColor._('revert');
  static const revertLayer = TextEmphasisColor._('revert-layer');
}
