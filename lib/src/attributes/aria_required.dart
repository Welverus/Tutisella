part of '../attributes.dart';

final class HtmlAriaRequired extends HtmlAttributeValue {
  const HtmlAriaRequired._(super.value) : super._();
  static const falseValue = HtmlAriaRequired._("false");
  static const trueValue = HtmlAriaRequired._("true");
  factory HtmlAriaRequired.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
