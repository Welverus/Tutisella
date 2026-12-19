part of '../attributes.dart';

/// [🇬🇧] Typed HTML `heading-reset` attribute value.
///
/// [🇹🇷] HTML `heading-reset` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `heading-reset` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(headingReset: HtmlHeadingReset(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHeadingReset extends HtmlAttributeValue {
  const HtmlHeadingReset(bool super.value) : super._();
  static const yes = HtmlHeadingReset(true);
  static const no = HtmlHeadingReset(false);
}
