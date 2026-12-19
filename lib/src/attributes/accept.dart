part of '../attributes.dart';

/// [🇬🇧] Typed HTML `accept` attribute value.
///
/// [🇹🇷] HTML `accept` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `accept` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(accept: HtmlAccept("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAccept extends HtmlAttributeValue {
  const HtmlAccept(String super.value) : super._();
  factory HtmlAccept.types(List<String> values) =>
      HtmlAccept(values.map(_htmlToken).join(", "));
}
