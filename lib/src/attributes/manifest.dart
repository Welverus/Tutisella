part of '../attributes.dart';

/// [🇬🇧] Typed HTML `manifest` attribute value.
///
/// [🇹🇷] HTML `manifest` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `manifest` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(manifest: HtmlManifest("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlManifest extends HtmlAttributeValue {
  const HtmlManifest(String super.value) : super._();
  const HtmlManifest.url(String value) : this(value);
  factory HtmlManifest.uri(Uri value) => HtmlManifest(value.toString());
}
