part of '../attributes.dart';

/// [🇬🇧] Typed HTML `image-srcset` attribute value.
///
/// [🇹🇷] HTML `image-srcset` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `image-srcset` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(imageSrcset: HtmlImageSrcset("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlImageSrcset extends HtmlAttributeValue {
  const HtmlImageSrcset(String super.value) : super._();
}
