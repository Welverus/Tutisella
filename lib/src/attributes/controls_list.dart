part of '../attributes.dart';

/// [🇬🇧] Typed HTML `controls-list` attribute value.
///
/// [🇹🇷] HTML `controls-list` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `controls-list` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(controlsList: HtmlControlsList.nodownload)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlControlsList extends HtmlAttributeValue {
  const HtmlControlsList._(super.value) : super._();
  static const nodownload = HtmlControlsList._("nodownload");
  static const nofullscreen = HtmlControlsList._("nofullscreen");
  static const noremoteplayback = HtmlControlsList._("noremoteplayback");
  factory HtmlControlsList.combine(List<HtmlControlsList> values) =>
      HtmlControlsList._(
        values.map((value) => value.value.toString()).join(" "),
      );
}
