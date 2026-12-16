part of '../attributes.dart';

final class HtmlContentEditable extends HtmlAttributeValue {
  const HtmlContentEditable._(super.value) : super._();
  static const falseValue = HtmlContentEditable._("false");
  static const plaintextOnly = HtmlContentEditable._("plaintext-only");
  static const trueValue = HtmlContentEditable._("true");
  factory HtmlContentEditable.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
