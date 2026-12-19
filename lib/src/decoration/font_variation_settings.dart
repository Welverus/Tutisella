part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-variation-settings` style property.
///
/// [🇹🇷] `font-variation-settings` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-variation-settings` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontVariationSettings: FontVariationSettings.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontVariationSettings extends PageDecorationValue {
  const FontVariationSettings._(super.value) : super._();
  static const normal = FontVariationSettings._('normal');
  static const inherit = FontVariationSettings._('inherit');
  static const initial = FontVariationSettings._('initial');
  static const unset = FontVariationSettings._('unset');
  static const revert = FontVariationSettings._('revert');
  static const revertLayer = FontVariationSettings._('revert-layer');
}
