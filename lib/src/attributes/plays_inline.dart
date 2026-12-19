part of '../attributes.dart';

/// [🇬🇧] Typed HTML `plays-inline` attribute value.
///
/// [🇹🇷] HTML `plays-inline` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `plays-inline` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(playsInline: HtmlPlaysInline(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPlaysInline extends HtmlAttributeValue {
  const HtmlPlaysInline(bool super.value) : super._();
  static const yes = HtmlPlaysInline(true);
  static const no = HtmlPlaysInline(false);
}
