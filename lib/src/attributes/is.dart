part of '../attributes.dart';

/// [🇬🇧] Typed HTML `is` attribute value.
///
/// [🇹🇷] HTML `is` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `is` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(isValue: HtmlIs("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlIs extends HtmlAttributeValue {
  const HtmlIs(String super.value) : super._();
}
