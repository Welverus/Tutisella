part of '../attributes.dart';

final class HtmlAriaDisabled extends HtmlAttributeValue {
  const HtmlAriaDisabled._(super.value) : super._();
  static const falseValue = HtmlAriaDisabled._("false");
  static const trueValue = HtmlAriaDisabled._("true");
  factory HtmlAriaDisabled.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
