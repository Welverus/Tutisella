part of '../attributes.dart';

/// [🇬🇧] Typed HTML `integrity` attribute value.
///
/// [🇹🇷] HTML `integrity` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `integrity` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(integrity: HtmlIntegrity("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlIntegrity extends HtmlAttributeValue {
  const HtmlIntegrity(String super.value) : super._();
}
