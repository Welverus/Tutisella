part of '../attributes.dart';

/// [🇬🇧] Typed HTML `access-key` attribute value.
///
/// [🇹🇷] HTML `access-key` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `access-key` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(accessKey: HtmlAccessKey("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAccessKey extends HtmlAttributeValue {
  const HtmlAccessKey(String super.value) : super._();
  factory HtmlAccessKey.tokens(List<String> values) =>
      HtmlAccessKey(_htmlTokens(values));
}
