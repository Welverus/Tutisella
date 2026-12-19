part of '../attributes.dart';

/// [🇬🇧] Typed HTML `date-time` attribute value.
///
/// [🇹🇷] HTML `date-time` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `date-time` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(dateTime: HtmlDateTime("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDateTime extends HtmlAttributeValue {
  const HtmlDateTime(String super.value) : super._();
}
