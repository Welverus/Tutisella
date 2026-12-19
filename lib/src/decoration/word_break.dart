part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `word-break` style property.
///
/// [🇹🇷] `word-break` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `word-break` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(wordBreak: WordBreak.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WordBreak extends PageDecorationValue {
  const WordBreak._(super.value) : super._();
  static const normal = WordBreak._('normal');
  static const breakAll = WordBreak._('break-all');
  static const keepAll = WordBreak._('keep-all');
  static const breakWord = WordBreak._('break-word');
  static const autoPhrase = WordBreak._('auto-phrase');
  static const inherit = WordBreak._('inherit');
  static const initial = WordBreak._('initial');
  static const unset = WordBreak._('unset');
  static const revert = WordBreak._('revert');
  static const revertLayer = WordBreak._('revert-layer');
}
