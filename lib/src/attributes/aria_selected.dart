part of '../attributes.dart';

final class HtmlAriaSelected extends HtmlAttributeValue {
  const HtmlAriaSelected._(super.value) : super._();
  static const falseValue = HtmlAriaSelected._("false");
  static const trueValue = HtmlAriaSelected._("true");
  static const undefined = HtmlAriaSelected._("undefined");
  factory HtmlAriaSelected.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
