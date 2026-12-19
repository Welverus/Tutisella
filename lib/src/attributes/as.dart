part of '../attributes.dart';

/// [🇬🇧] Typed HTML `as` attribute value.
///
/// [🇹🇷] HTML `as` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `as` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(asValue: HtmlAs("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAs extends HtmlAttributeValue {
  const HtmlAs(String super.value) : super._();
  static const modulepreload = HtmlAs("modulepreload");
  static const preload = HtmlAs("preload");
}
