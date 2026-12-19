part of '../attributes.dart';

/// [🇬🇧] Typed HTML `src-set` attribute value.
///
/// [🇹🇷] HTML `src-set` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `src-set` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(srcSet: HtmlSrcSet("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSrcSet extends HtmlAttributeValue {
  const HtmlSrcSet(String super.value) : super._();
}
