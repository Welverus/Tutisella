part of '../attributes.dart';

/// [🇬🇧] Typed HTML `media` attribute value.
///
/// [🇹🇷] HTML `media` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `media` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(media: HtmlMedia("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMedia extends HtmlAttributeValue {
  const HtmlMedia(String super.value) : super._();
}
