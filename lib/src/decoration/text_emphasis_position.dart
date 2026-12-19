part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-emphasis-position` style property.
///
/// [🇹🇷] `text-emphasis-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-emphasis-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textEmphasisPosition: TextEmphasisPosition.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextEmphasisPosition extends PageDecorationValue {
  const TextEmphasisPosition._(super.value) : super._();
  static const auto = TextEmphasisPosition._('auto');
  static const over = TextEmphasisPosition._('over');
  static const under = TextEmphasisPosition._('under');
  static const inherit = TextEmphasisPosition._('inherit');
  static const initial = TextEmphasisPosition._('initial');
  static const unset = TextEmphasisPosition._('unset');
  static const revert = TextEmphasisPosition._('revert');
  static const revertLayer = TextEmphasisPosition._('revert-layer');
}
