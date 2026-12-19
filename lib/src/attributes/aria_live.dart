part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-live` attribute value.
///
/// [🇹🇷] HTML `aria-live` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-live` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaLive: HtmlAriaLive.assertive)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaLive extends HtmlAttributeValue {
  const HtmlAriaLive._(super.value) : super._();
  static const assertive = HtmlAriaLive._("assertive");
  static const off = HtmlAriaLive._("off");
  static const polite = HtmlAriaLive._("polite");
}
