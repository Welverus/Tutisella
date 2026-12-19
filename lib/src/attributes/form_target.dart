part of '../attributes.dart';

/// [🇬🇧] Typed HTML `form-target` attribute value.
///
/// [🇹🇷] HTML `form-target` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `form-target` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(formTarget: HtmlFormTarget("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlFormTarget extends HtmlAttributeValue {
  const HtmlFormTarget(String super.value) : super._();
}
