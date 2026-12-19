part of '../attributes.dart';

/// [🇬🇧] Typed HTML `form-action` attribute value.
///
/// [🇹🇷] HTML `form-action` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `form-action` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(formAction: HtmlFormAction("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlFormAction extends HtmlAttributeValue {
  const HtmlFormAction(String super.value) : super._();
  const HtmlFormAction.url(String value) : this(value);
  factory HtmlFormAction.uri(Uri value) => HtmlFormAction(value.toString());
}
