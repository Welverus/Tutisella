part of '../attributes.dart';

final class HtmlAriaAutoComplete extends HtmlAttributeValue {
  const HtmlAriaAutoComplete._(super.value) : super._();
  static const both = HtmlAriaAutoComplete._("both");
  static const inline = HtmlAriaAutoComplete._("inline");
  static const list = HtmlAriaAutoComplete._("list");
  static const none = HtmlAriaAutoComplete._("none");
}
