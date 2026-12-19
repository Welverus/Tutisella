part of '../attributes.dart';

/// [🇬🇧] Typed HTML `pattern` attribute value.
///
/// [🇹🇷] HTML `pattern` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `pattern` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(pattern: HtmlPattern("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPattern extends HtmlAttributeValue {
  const HtmlPattern(String super.value) : super._();
}
