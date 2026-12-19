part of '../attributes.dart';

/// [🇬🇧] Typed HTML `profile` attribute value.
///
/// [🇹🇷] HTML `profile` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `profile` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(profile: HtmlProfile("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlProfile extends HtmlAttributeValue {
  const HtmlProfile(String super.value) : super._();
  const HtmlProfile.url(String value) : this(value);
  factory HtmlProfile.uri(Uri value) => HtmlProfile(value.toString());
}
