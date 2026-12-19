part of '../attributes.dart';

/// [🇬🇧] Typed HTML `multiple` attribute value.
///
/// [🇹🇷] HTML `multiple` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `multiple` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(multiple: HtmlMultiple(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMultiple extends HtmlAttributeValue {
  const HtmlMultiple(bool super.value) : super._();
  static const yes = HtmlMultiple(true);
  static const no = HtmlMultiple(false);
}
