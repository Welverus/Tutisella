part of '../attributes.dart';

final class HtmlAutoCapitalize extends HtmlAttributeValue {
  const HtmlAutoCapitalize._(super.value) : super._();
  static const characters = HtmlAutoCapitalize._("characters");
  static const none = HtmlAutoCapitalize._("none");
  static const off = HtmlAutoCapitalize._("off");
  static const on = HtmlAutoCapitalize._("on");
  static const sentences = HtmlAutoCapitalize._("sentences");
  static const words = HtmlAutoCapitalize._("words");
}
