part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variant-alternates` style property.
///
/// [🇹🇷] `font-variant-alternates` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variant-alternates` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariantAlternates: FontVariantAlternates.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariantAlternates extends PageDecorationValue {
  const FontVariantAlternates._(super.value) : super._();
  static const normal = FontVariantAlternates._('normal');
  static const historicalForms = FontVariantAlternates._('historical-forms');
  static const inherit = FontVariantAlternates._('inherit');
  static const initial = FontVariantAlternates._('initial');
  static const unset = FontVariantAlternates._('unset');
  static const revert = FontVariantAlternates._('revert');
  static const revertLayer = FontVariantAlternates._('revert-layer');
}
