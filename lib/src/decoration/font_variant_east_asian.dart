part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant-east-asian` style property.
///
/// [🇹🇷] `font-variant-east-asian` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant-east-asian` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariantEastAsian: FontVariantEastAsian.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariantEastAsian extends PageDecorationValue {
  const FontVariantEastAsian._(super.value) : super._();
  static const normal = FontVariantEastAsian._('normal');
  static const jis78 = FontVariantEastAsian._('jis78');
  static const jis83 = FontVariantEastAsian._('jis83');
  static const jis90 = FontVariantEastAsian._('jis90');
  static const jis04 = FontVariantEastAsian._('jis04');
  static const simplified = FontVariantEastAsian._('simplified');
  static const traditional = FontVariantEastAsian._('traditional');
  static const fullWidth = FontVariantEastAsian._('full-width');
  static const proportionalWidth = FontVariantEastAsian._('proportional-width');
  static const ruby = FontVariantEastAsian._('ruby');
  static const inherit = FontVariantEastAsian._('inherit');
  static const initial = FontVariantEastAsian._('initial');
  static const unset = FontVariantEastAsian._('unset');
  static const revert = FontVariantEastAsian._('revert');
  static const revertLayer = FontVariantEastAsian._('revert-layer');
}
