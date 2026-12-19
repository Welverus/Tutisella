part of '../attributes.dart';

/// [🇬🇧] Typed HTML `writing-suggestions` attribute value.
///
/// [🇹🇷] HTML `writing-suggestions` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `writing-suggestions` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(writingSuggestions: HtmlWritingSuggestions.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlWritingSuggestions extends HtmlAttributeValue {
  const HtmlWritingSuggestions._(super.value) : super._();
  static const falseValue = HtmlWritingSuggestions._("false");
  static const trueValue = HtmlWritingSuggestions._("true");
  factory HtmlWritingSuggestions.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
