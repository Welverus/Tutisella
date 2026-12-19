part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-flow-to` attribute value.
///
/// [🇹🇷] HTML `aria-flow-to` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-flow-to` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaFlowTo: HtmlAriaFlowTo("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaFlowTo extends HtmlAttributeValue {
  const HtmlAriaFlowTo(String super.value) : super._();
  factory HtmlAriaFlowTo.tokens(List<String> values) =>
      HtmlAriaFlowTo(_htmlTokens(values));
}
