part of '../attributes.dart';

/// [🇬🇧] Typed HTML `inert` attribute value.
///
/// [🇹🇷] HTML `inert` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `inert` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(inert: HtmlInert(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlInert extends HtmlAttributeValue {
  const HtmlInert(bool super.value) : super._();
  static const yes = HtmlInert(true);
  static const no = HtmlInert(false);
}
