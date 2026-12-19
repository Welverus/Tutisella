part of '../attributes.dart';

/// [🇬🇧] Typed HTML `allow-payment-request` attribute value.
///
/// [🇹🇷] HTML `allow-payment-request` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `allow-payment-request` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(allowPaymentRequest: HtmlAllowPaymentRequest(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAllowPaymentRequest extends HtmlAttributeValue {
  const HtmlAllowPaymentRequest(bool super.value) : super._();
  static const yes = HtmlAllowPaymentRequest(true);
  static const no = HtmlAllowPaymentRequest(false);
}
