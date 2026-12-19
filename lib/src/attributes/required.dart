part of '../attributes.dart';

/// [🇬🇧] Typed HTML `required` attribute value.
///
/// [🇹🇷] HTML `required` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `required` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(required: HtmlRequired(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlRequired extends HtmlAttributeValue {
  const HtmlRequired(bool super.value) : super._();
  static const yes = HtmlRequired(true);
  static const no = HtmlRequired(false);
}
