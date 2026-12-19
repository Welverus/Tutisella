part of '../attributes.dart';

/// [🇬🇧] Typed HTML `type-must-match` attribute value.
///
/// [🇹🇷] HTML `type-must-match` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `type-must-match` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(typeMustMatch: HtmlTypeMustMatch(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlTypeMustMatch extends HtmlAttributeValue {
  const HtmlTypeMustMatch(bool super.value) : super._();
  static const yes = HtmlTypeMustMatch(true);
  static const no = HtmlTypeMustMatch(false);
}
