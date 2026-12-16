part of '../attributes.dart';

final class HtmlAriaModal extends HtmlAttributeValue {
  const HtmlAriaModal._(super.value) : super._();
  static const falseValue = HtmlAriaModal._("false");
  static const trueValue = HtmlAriaModal._("true");
  factory HtmlAriaModal.fromBool(bool value) => value ? trueValue : falseValue;
}
