part of '../attributes.dart';

final class HtmlBlocking extends HtmlAttributeValue {
  const HtmlBlocking._(super.value) : super._();
  static const render = HtmlBlocking._("render");
  factory HtmlBlocking.combine(List<HtmlBlocking> values) =>
      HtmlBlocking._(values.map((value) => value.value.toString()).join(" "));
}
