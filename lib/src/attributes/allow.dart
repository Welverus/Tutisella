part of '../attributes.dart';

/// [🇬🇧] Typed HTML `allow` attribute value.
///
/// [🇹🇷] HTML `allow` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `allow` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(allow: HtmlAllow("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAllow extends HtmlAttributeValue {
  const HtmlAllow(String super.value) : super._();
}
