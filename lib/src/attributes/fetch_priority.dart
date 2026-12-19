part of '../attributes.dart';

/// [🇬🇧] Typed HTML `fetch-priority` attribute value.
///
/// [🇹🇷] HTML `fetch-priority` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `fetch-priority` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(fetchPriority: HtmlFetchPriority.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlFetchPriority extends HtmlAttributeValue {
  const HtmlFetchPriority._(super.value) : super._();
  static const auto = HtmlFetchPriority._("auto");
  static const high = HtmlFetchPriority._("high");
  static const low = HtmlFetchPriority._("low");
}
