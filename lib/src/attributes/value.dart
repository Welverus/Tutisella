part of '../attributes.dart';

final class HtmlValue extends HtmlAttributeValue {
  const HtmlValue(String super.value) : super._();
  factory HtmlValue.number(num value) =>
      HtmlValue(_htmlNumber(value).toString());
  factory HtmlValue.date(DateTime value) => HtmlValue(_htmlDate(value));
}
