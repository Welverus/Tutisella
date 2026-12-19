part of '../attributes.dart';

/// [🇬🇧] Typed HTML `translate` attribute value.
///
/// [🇹🇷] HTML `translate` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `translate` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(translate: HtmlTranslate.no)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlTranslate extends HtmlAttributeValue {
  const HtmlTranslate._(super.value) : super._();
  static const no = HtmlTranslate._("no");
  static const yes = HtmlTranslate._("yes");
}
