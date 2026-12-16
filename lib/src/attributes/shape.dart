part of '../attributes.dart';

final class HtmlShape extends HtmlAttributeValue {
  const HtmlShape._(super.value) : super._();
  static const circle = HtmlShape._("circle");
  static const defaultValue = HtmlShape._("default");
  static const poly = HtmlShape._("poly");
  static const rect = HtmlShape._("rect");
}
