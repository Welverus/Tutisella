part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-language-override` style property.
///
/// [🇹🇷] `font-language-override` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-language-override` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontLanguageOverride: FontLanguageOverride.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontLanguageOverride extends PageDecorationValue {
  const FontLanguageOverride._(super.value) : super._();
  static const normal = FontLanguageOverride._('normal');
  static const inherit = FontLanguageOverride._('inherit');
  static const initial = FontLanguageOverride._('initial');
  static const unset = FontLanguageOverride._('unset');
  static const revert = FontLanguageOverride._('revert');
  static const revertLayer = FontLanguageOverride._('revert-layer');
}
