part of '../attributes.dart';

final class HtmlAriaMultiSelectable extends HtmlAttributeValue {
  const HtmlAriaMultiSelectable._(super.value) : super._();
  static const falseValue = HtmlAriaMultiSelectable._("false");
  static const trueValue = HtmlAriaMultiSelectable._("true");
  factory HtmlAriaMultiSelectable.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
