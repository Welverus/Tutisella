part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-auto-complete` attribute value.
///
/// [🇹🇷] HTML `aria-auto-complete` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-auto-complete` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaAutoComplete: HtmlAriaAutoComplete.both)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaAutoComplete extends HtmlAttributeValue {
  const HtmlAriaAutoComplete._(super.value) : super._();
  static const both = HtmlAriaAutoComplete._("both");
  static const inline = HtmlAriaAutoComplete._("inline");
  static const list = HtmlAriaAutoComplete._("list");
  static const none = HtmlAriaAutoComplete._("none");
}
