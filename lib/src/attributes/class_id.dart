part of '../attributes.dart';

/// [🇬🇧] Typed HTML `class-id` attribute value.
///
/// [🇹🇷] HTML `class-id` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `class-id` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(classId: HtmlClassId("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlClassId extends HtmlAttributeValue {
  const HtmlClassId(String super.value) : super._();
  const HtmlClassId.url(String value) : this(value);
  factory HtmlClassId.uri(Uri value) => HtmlClassId(value.toString());
}
