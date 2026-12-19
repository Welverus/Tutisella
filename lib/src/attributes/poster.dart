part of '../attributes.dart';

/// [🇬🇧] Typed HTML `poster` attribute value.
///
/// [🇹🇷] HTML `poster` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `poster` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(poster: HtmlPoster("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPoster extends HtmlAttributeValue {
  const HtmlPoster(String super.value) : super._();
  const HtmlPoster.url(String value) : this(value);
  factory HtmlPoster.uri(Uri value) => HtmlPoster(value.toString());
}
