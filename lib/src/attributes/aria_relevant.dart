part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-relevant` attribute value.
///
/// [🇹🇷] HTML `aria-relevant` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-relevant` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaRelevant: HtmlAriaRelevant.additions)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaRelevant extends HtmlAttributeValue {
  const HtmlAriaRelevant._(super.value) : super._();
  static const additions = HtmlAriaRelevant._("additions");
  static const additionsText = HtmlAriaRelevant._("additions text");
  static const all = HtmlAriaRelevant._("all");
  static const removals = HtmlAriaRelevant._("removals");
  static const text = HtmlAriaRelevant._("text");
  factory HtmlAriaRelevant.combine(List<HtmlAriaRelevant> values) =>
      HtmlAriaRelevant._(
        values.map((value) => value.value.toString()).join(" "),
      );
}
