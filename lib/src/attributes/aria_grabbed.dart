part of '../attributes.dart';

final class HtmlAriaGrabbed extends HtmlAttributeValue {
  const HtmlAriaGrabbed._(super.value) : super._();
  static const falseValue = HtmlAriaGrabbed._("false");
  static const trueValue = HtmlAriaGrabbed._("true");
  static const undefined = HtmlAriaGrabbed._("undefined");
  factory HtmlAriaGrabbed.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
