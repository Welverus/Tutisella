part of '../attributes.dart';

/// [🇬🇧] Typed HTML `compact` attribute value.
///
/// [🇹🇷] HTML `compact` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `compact` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(compact: HtmlCompact(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCompact extends HtmlAttributeValue {
  const HtmlCompact(bool super.value) : super._();
  static const yes = HtmlCompact(true);
  static const no = HtmlCompact(false);
}
