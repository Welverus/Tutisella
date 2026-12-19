part of '../attributes.dart';

/// [🇬🇧] Typed HTML `action` attribute value.
///
/// [🇹🇷] HTML `action` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `action` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(action: HtmlAction("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAction extends HtmlAttributeValue {
  const HtmlAction(String super.value) : super._();
  const HtmlAction.url(String value) : this(value);
  factory HtmlAction.uri(Uri value) => HtmlAction(value.toString());
}
