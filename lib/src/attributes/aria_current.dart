part of '../attributes.dart';

final class HtmlAriaCurrent extends HtmlAttributeValue {
  const HtmlAriaCurrent._(super.value) : super._();
  static const date = HtmlAriaCurrent._("date");
  static const falseValue = HtmlAriaCurrent._("false");
  static const location = HtmlAriaCurrent._("location");
  static const page = HtmlAriaCurrent._("page");
  static const step = HtmlAriaCurrent._("step");
  static const time = HtmlAriaCurrent._("time");
  static const trueValue = HtmlAriaCurrent._("true");
  factory HtmlAriaCurrent.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
