part of '../attributes.dart';

/// [🇬🇧] Typed HTML `switch` attribute value.
///
/// [🇹🇷] HTML `switch` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `switch` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(switchValue: HtmlSwitch(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSwitch extends HtmlAttributeValue {
  const HtmlSwitch(bool super.value) : super._();
  static const yes = HtmlSwitch(true);
  static const no = HtmlSwitch(false);
}
