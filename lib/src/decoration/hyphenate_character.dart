part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `hyphenate-character` style property.
///
/// [🇹🇷] `hyphenate-character` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `hyphenate-character` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(hyphenateCharacter: HyphenateCharacter.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HyphenateCharacter extends PageDecorationValue {
  const HyphenateCharacter._(super.value) : super._();
  static const auto = HyphenateCharacter._('auto');
  static const inherit = HyphenateCharacter._('inherit');
  static const initial = HyphenateCharacter._('initial');
  static const unset = HyphenateCharacter._('unset');
  static const revert = HyphenateCharacter._('revert');
  static const revertLayer = HyphenateCharacter._('revert-layer');
}
