part of '../attributes.dart';

/// [🇬🇧] Typed HTML `content-editable` attribute value.
///
/// [🇹🇷] HTML `content-editable` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `content-editable` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(contentEditable: HtmlContentEditable.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlContentEditable extends HtmlAttributeValue {
  const HtmlContentEditable._(super.value) : super._();
  static const falseValue = HtmlContentEditable._("false");
  static const plaintextOnly = HtmlContentEditable._("plaintext-only");
  static const trueValue = HtmlContentEditable._("true");
  factory HtmlContentEditable.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
