part of '../attributes.dart';

/// [🇬🇧] Typed HTML `link` attribute value.
///
/// [🇹🇷] HTML `link` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `link` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(link: HtmlLink("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlLink extends HtmlAttributeValue {
  const HtmlLink(String super.value) : super._();
}
