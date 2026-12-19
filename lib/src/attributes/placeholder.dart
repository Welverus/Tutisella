part of '../attributes.dart';

/// [🇬🇧] Typed HTML `placeholder` attribute value.
///
/// [🇹🇷] HTML `placeholder` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `placeholder` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(placeholder: HtmlPlaceholder("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPlaceholder extends HtmlAttributeValue {
  const HtmlPlaceholder(String super.value) : super._();
}
