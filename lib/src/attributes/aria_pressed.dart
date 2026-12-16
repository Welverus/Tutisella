part of '../attributes.dart';

final class HtmlAriaPressed extends HtmlAttributeValue {
  const HtmlAriaPressed._(super.value) : super._();
  static const falseValue = HtmlAriaPressed._("false");
  static const mixed = HtmlAriaPressed._("mixed");
  static const trueValue = HtmlAriaPressed._("true");
  static const undefined = HtmlAriaPressed._("undefined");
  factory HtmlAriaPressed.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
