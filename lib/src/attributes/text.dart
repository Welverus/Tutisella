part of '../attributes.dart';

/// [🇬🇧] Typed HTML `text` attribute value.
///
/// [🇹🇷] HTML `text` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `text` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(text: HtmlText("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlText extends HtmlAttributeValue {
  const HtmlText(String super.value) : super._();
}
