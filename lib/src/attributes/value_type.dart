part of '../attributes.dart';

/// [🇬🇧] Typed HTML `value-type` attribute value.
///
/// [🇹🇷] HTML `value-type` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `value-type` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(valueType: HtmlValueType("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlValueType extends HtmlAttributeValue {
  const HtmlValueType(String super.value) : super._();
}
