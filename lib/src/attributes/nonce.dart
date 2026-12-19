part of '../attributes.dart';

/// [🇬🇧] Typed HTML `nonce` attribute value.
///
/// [🇹🇷] HTML `nonce` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `nonce` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(nonce: HtmlNonce("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlNonce extends HtmlAttributeValue {
  const HtmlNonce(String super.value) : super._();
}
