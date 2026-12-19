part of '../attributes.dart';

/// [🇬🇧] Typed HTML `spellcheck` attribute value.
///
/// [🇹🇷] HTML `spellcheck` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `spellcheck` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(spellcheck: HtmlSpellcheck.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSpellcheck extends HtmlAttributeValue {
  const HtmlSpellcheck._(super.value) : super._();
  static const falseValue = HtmlSpellcheck._("false");
  static const trueValue = HtmlSpellcheck._("true");
  factory HtmlSpellcheck.fromBool(bool value) => value ? trueValue : falseValue;
}
