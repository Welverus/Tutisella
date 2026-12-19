part of '../attributes.dart';

/// [🇬🇧] Typed HTML `label` attribute value.
///
/// [🇹🇷] HTML `label` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `label` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(label: HtmlLabel("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlLabel extends HtmlAttributeValue {
  const HtmlLabel(String super.value) : super._();
}
