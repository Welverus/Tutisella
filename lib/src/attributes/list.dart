part of '../attributes.dart';

/// [🇬🇧] Typed HTML `list` attribute value.
///
/// [🇹🇷] HTML `list` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `list` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(list: HtmlList("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlList extends HtmlAttributeValue {
  const HtmlList(String super.value) : super._();
}
