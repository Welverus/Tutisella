part of '../attributes.dart';

final class HtmlAriaMultiLine extends HtmlAttributeValue {
  const HtmlAriaMultiLine._(super.value) : super._();
  static const falseValue = HtmlAriaMultiLine._("false");
  static const trueValue = HtmlAriaMultiLine._("true");
  factory HtmlAriaMultiLine.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
