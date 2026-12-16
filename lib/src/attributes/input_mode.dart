part of '../attributes.dart';

final class HtmlInputMode extends HtmlAttributeValue {
  const HtmlInputMode._(super.value) : super._();
  static const decimal = HtmlInputMode._("decimal");
  static const email = HtmlInputMode._("email");
  static const none = HtmlInputMode._("none");
  static const numeric = HtmlInputMode._("numeric");
  static const search = HtmlInputMode._("search");
  static const tel = HtmlInputMode._("tel");
  static const text = HtmlInputMode._("text");
  static const url = HtmlInputMode._("url");
}
