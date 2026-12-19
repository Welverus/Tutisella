part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-level` attribute value.
///
/// [🇹🇷] HTML `aria-level` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-level` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaLevel: HtmlAriaLevel(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaLevel extends HtmlAttributeValue {
  HtmlAriaLevel(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaLevel.number(int value) : this(value);
}
