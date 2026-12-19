part of '../attributes.dart';

/// [🇬🇧] Typed HTML `ping` attribute value.
///
/// [🇹🇷] HTML `ping` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `ping` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ping: HtmlPing("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPing extends HtmlAttributeValue {
  const HtmlPing(String super.value) : super._();
  factory HtmlPing.tokens(List<String> values) => HtmlPing(_htmlTokens(values));
}
