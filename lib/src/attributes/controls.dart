part of '../attributes.dart';

/// [🇬🇧] Typed HTML `controls` attribute value.
///
/// [🇹🇷] HTML `controls` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `controls` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(controls: HtmlControls(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlControls extends HtmlAttributeValue {
  const HtmlControls(bool super.value) : super._();
  static const yes = HtmlControls(true);
  static const no = HtmlControls(false);
}
