part of '../attributes.dart';

/// [🇬🇧] Typed HTML `form` attribute value.
///
/// [🇹🇷] HTML `form` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `form` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(form: HtmlForm("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlForm extends HtmlAttributeValue {
  const HtmlForm(String super.value) : super._();
}
