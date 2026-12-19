part of '../attributes.dart';

/// [🇬🇧] Typed HTML `read-only` attribute value.
///
/// [🇹🇷] HTML `read-only` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `read-only` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(readOnly: HtmlReadOnly(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlReadOnly extends HtmlAttributeValue {
  const HtmlReadOnly(bool super.value) : super._();
  static const yes = HtmlReadOnly(true);
  static const no = HtmlReadOnly(false);
}
