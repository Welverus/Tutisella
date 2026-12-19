part of '../attributes.dart';

/// [🇬🇧] Typed HTML `content` attribute value.
///
/// [🇹🇷] HTML `content` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `content` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(content: HtmlContent("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlContent extends HtmlAttributeValue {
  const HtmlContent(String super.value) : super._();
}
