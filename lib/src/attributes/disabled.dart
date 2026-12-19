part of '../attributes.dart';

/// [🇬🇧] Typed HTML `disabled` attribute value.
///
/// [🇹🇷] HTML `disabled` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `disabled` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(disabled: HtmlDisabled(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDisabled extends HtmlAttributeValue {
  const HtmlDisabled(bool super.value) : super._();
  static const yes = HtmlDisabled(true);
  static const no = HtmlDisabled(false);
}
