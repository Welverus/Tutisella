part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `speak-as` style property.
///
/// [🇹🇷] `speak-as` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `speak-as` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(speakAs: SpeakAs.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class SpeakAs extends PageDecorationValue {
  const SpeakAs._(super.value) : super._();
  static const normal = SpeakAs._('normal');
  static const spellOut = SpeakAs._('spell-out');
  static const digits = SpeakAs._('digits');
  static const literalPunctuation = SpeakAs._('literal-punctuation');
  static const noPunctuation = SpeakAs._('no-punctuation');
  static const inherit = SpeakAs._('inherit');
  static const initial = SpeakAs._('initial');
  static const unset = SpeakAs._('unset');
  static const revert = SpeakAs._('revert');
  static const revertLayer = SpeakAs._('revert-layer');
}
