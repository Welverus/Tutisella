part of '../attributes.dart';

final class HtmlAriaExpanded extends HtmlAttributeValue {
  const HtmlAriaExpanded._(super.value) : super._();
  static const falseValue = HtmlAriaExpanded._("false");
  static const trueValue = HtmlAriaExpanded._("true");
  static const undefined = HtmlAriaExpanded._("undefined");
  factory HtmlAriaExpanded.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
