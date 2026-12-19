part of '../attributes.dart';

/// [🇬🇧] Typed HTML `version` attribute value.
///
/// [🇹🇷] HTML `version` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `version` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(version: HtmlVersion("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlVersion extends HtmlAttributeValue {
  const HtmlVersion(String super.value) : super._();
}
