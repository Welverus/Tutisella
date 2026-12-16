part of '../attributes.dart';

final class HtmlAriaInvalid extends HtmlAttributeValue {
  const HtmlAriaInvalid._(super.value) : super._();
  static const falseValue = HtmlAriaInvalid._("false");
  static const grammar = HtmlAriaInvalid._("grammar");
  static const spelling = HtmlAriaInvalid._("spelling");
  static const trueValue = HtmlAriaInvalid._("true");
  factory HtmlAriaInvalid.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
