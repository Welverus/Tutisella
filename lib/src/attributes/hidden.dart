part of '../attributes.dart';

/// [🇬🇧] Typed HTML `hidden` attribute value.
///
/// [🇹🇷] HTML `hidden` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `hidden` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(hidden: HtmlHidden(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHidden extends HtmlAttributeValue {
  const HtmlHidden(bool super.value) : super._();
  const HtmlHidden._(super.value) : super._();
  static const yes = HtmlHidden(true);
  static const no = HtmlHidden(false);
  static const untilFound = HtmlHidden._("until-found");
}
