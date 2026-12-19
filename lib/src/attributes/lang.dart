part of '../attributes.dart';

/// [🇬🇧] Typed HTML `lang` attribute value.
///
/// [🇹🇷] HTML `lang` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `lang` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(lang: HtmlLang("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlLang extends HtmlAttributeValue {
  const HtmlLang(String super.value) : super._();
}
