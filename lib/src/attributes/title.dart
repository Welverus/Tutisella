part of '../attributes.dart';

/// [🇬🇧] Typed HTML `title` attribute value.
///
/// [🇹🇷] HTML `title` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `title` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(title: HtmlTitle("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlTitle extends HtmlAttributeValue {
  const HtmlTitle(String super.value) : super._();
}
