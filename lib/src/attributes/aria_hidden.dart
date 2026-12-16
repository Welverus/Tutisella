part of '../attributes.dart';

final class HtmlAriaHidden extends HtmlAttributeValue {
  const HtmlAriaHidden._(super.value) : super._();
  static const falseValue = HtmlAriaHidden._("false");
  static const trueValue = HtmlAriaHidden._("true");
  factory HtmlAriaHidden.fromBool(bool value) => value ? trueValue : falseValue;
}
