part of '../attributes.dart';

/// [🇬🇧] Typed HTML `declare` attribute value.
///
/// [🇹🇷] HTML `declare` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `declare` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(declare: HtmlDeclare(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDeclare extends HtmlAttributeValue {
  const HtmlDeclare(bool super.value) : super._();
  static const yes = HtmlDeclare(true);
  static const no = HtmlDeclare(false);
}
