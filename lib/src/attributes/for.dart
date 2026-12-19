part of '../attributes.dart';

/// [🇬🇧] Typed HTML `for` attribute value.
///
/// [🇹🇷] HTML `for` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `for` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(htmlFor: HtmlFor("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlFor extends HtmlAttributeValue {
  const HtmlFor(String super.value) : super._();
}
