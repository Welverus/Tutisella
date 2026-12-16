part of '../attributes.dart';

final class HtmlAriaDropeffect extends HtmlAttributeValue {
  const HtmlAriaDropeffect._(super.value) : super._();
  static const copy = HtmlAriaDropeffect._("copy");
  static const execute = HtmlAriaDropeffect._("execute");
  static const link = HtmlAriaDropeffect._("link");
  static const move = HtmlAriaDropeffect._("move");
  static const none = HtmlAriaDropeffect._("none");
  static const popup = HtmlAriaDropeffect._("popup");
  factory HtmlAriaDropeffect.combine(List<HtmlAriaDropeffect> values) =>
      HtmlAriaDropeffect._(
        values.map((value) => value.value.toString()).join(" "),
      );
}
