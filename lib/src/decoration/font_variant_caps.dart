part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant-caps` style property.
///
/// [🇹🇷] `font-variant-caps` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant-caps` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariantCaps: FontVariantCaps.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariantCaps extends PageDecorationValue {
  const FontVariantCaps._(super.value) : super._();
  static const normal = FontVariantCaps._('normal');
  static const smallCaps = FontVariantCaps._('small-caps');
  static const allSmallCaps = FontVariantCaps._('all-small-caps');
  static const petiteCaps = FontVariantCaps._('petite-caps');
  static const allPetiteCaps = FontVariantCaps._('all-petite-caps');
  static const unicase = FontVariantCaps._('unicase');
  static const titlingCaps = FontVariantCaps._('titling-caps');
  static const inherit = FontVariantCaps._('inherit');
  static const initial = FontVariantCaps._('initial');
  static const unset = FontVariantCaps._('unset');
  static const revert = FontVariantCaps._('revert');
  static const revertLayer = FontVariantCaps._('revert-layer');
}
