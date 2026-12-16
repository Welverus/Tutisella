part of '../attributes.dart';

final class HtmlAllowPaymentRequest extends HtmlAttributeValue {
  const HtmlAllowPaymentRequest(bool super.value) : super._();
  static const yes = HtmlAllowPaymentRequest(true);
  static const no = HtmlAllowPaymentRequest(false);
}
