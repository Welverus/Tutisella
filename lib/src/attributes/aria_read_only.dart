part of '../attributes.dart';

final class HtmlAriaReadOnly extends HtmlAttributeValue {
  const HtmlAriaReadOnly._(super.value) : super._();
  static const falseValue = HtmlAriaReadOnly._("false");
  static const trueValue = HtmlAriaReadOnly._("true");
  factory HtmlAriaReadOnly.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
