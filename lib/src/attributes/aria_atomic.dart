part of '../attributes.dart';

final class HtmlAriaAtomic extends HtmlAttributeValue {
  const HtmlAriaAtomic._(super.value) : super._();
  static const falseValue = HtmlAriaAtomic._("false");
  static const trueValue = HtmlAriaAtomic._("true");
  factory HtmlAriaAtomic.fromBool(bool value) => value ? trueValue : falseValue;
}
