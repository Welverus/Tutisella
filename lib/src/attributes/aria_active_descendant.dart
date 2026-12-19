part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-active-descendant` attribute value.
///
/// [🇹🇷] HTML `aria-active-descendant` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-active-descendant` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaActiveDescendant: HtmlAriaActiveDescendant("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaActiveDescendant extends HtmlAttributeValue {
  const HtmlAriaActiveDescendant(String super.value) : super._();
}
