part of '../attributes.dart';

final class HtmlAriaChecked extends HtmlAttributeValue {
  const HtmlAriaChecked._(super.value) : super._();
  static const falseValue = HtmlAriaChecked._("false");
  static const mixed = HtmlAriaChecked._("mixed");
  static const trueValue = HtmlAriaChecked._("true");
  static const undefined = HtmlAriaChecked._("undefined");
  factory HtmlAriaChecked.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
