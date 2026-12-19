part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `word-wrap` style property.
///
/// [🇹🇷] `word-wrap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `word-wrap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(wordWrap: WordWrap.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WordWrap extends PageDecorationValue {
  const WordWrap._(super.value) : super._();
  static const normal = WordWrap._('normal');
  static const breakWord = WordWrap._('break-word');
  static const inherit = WordWrap._('inherit');
  static const initial = WordWrap._('initial');
  static const unset = WordWrap._('unset');
  static const revert = WordWrap._('revert');
  static const revertLayer = WordWrap._('revert-layer');
}
