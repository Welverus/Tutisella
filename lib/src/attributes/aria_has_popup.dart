part of '../attributes.dart';

final class HtmlAriaHasPopup extends HtmlAttributeValue {
  const HtmlAriaHasPopup._(super.value) : super._();
  static const dialog = HtmlAriaHasPopup._("dialog");
  static const falseValue = HtmlAriaHasPopup._("false");
  static const grid = HtmlAriaHasPopup._("grid");
  static const listbox = HtmlAriaHasPopup._("listbox");
  static const menu = HtmlAriaHasPopup._("menu");
  static const tree = HtmlAriaHasPopup._("tree");
  static const trueValue = HtmlAriaHasPopup._("true");
  factory HtmlAriaHasPopup.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
