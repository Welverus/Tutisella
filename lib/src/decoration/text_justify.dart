part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-justify` style property.
///
/// [🇹🇷] `text-justify` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-justify` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textJustify: TextJustify.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextJustify extends PageDecorationValue {
  const TextJustify._(super.value) : super._();
  static const auto = TextJustify._('auto');
  static const interCharacter = TextJustify._('inter-character');
  static const interWord = TextJustify._('inter-word');
  static const none = TextJustify._('none');
  static const inherit = TextJustify._('inherit');
  static const initial = TextJustify._('initial');
  static const unset = TextJustify._('unset');
  static const revert = TextJustify._('revert');
  static const revertLayer = TextJustify._('revert-layer');
}
