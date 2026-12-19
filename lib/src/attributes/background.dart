part of '../attributes.dart';

/// [🇬🇧] Typed HTML `background` attribute value.
///
/// [🇹🇷] HTML `background` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `background` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(background: HtmlBackground("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlBackground extends HtmlAttributeValue {
  const HtmlBackground(String super.value) : super._();
  const HtmlBackground.url(String value) : this(value);
  factory HtmlBackground.uri(Uri value) => HtmlBackground(value.toString());
}
