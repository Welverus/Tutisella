part of '../attributes.dart';

final class HtmlAriaOrientation extends HtmlAttributeValue {
  const HtmlAriaOrientation._(super.value) : super._();
  static const horizontal = HtmlAriaOrientation._("horizontal");
  static const undefined = HtmlAriaOrientation._("undefined");
  static const vertical = HtmlAriaOrientation._("vertical");
}
