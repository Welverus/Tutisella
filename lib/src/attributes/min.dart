part of '../attributes.dart';

final class HtmlMin extends HtmlAttributeValue {
  const HtmlMin(String super.value) : super._();
  factory HtmlMin.number(num value) => HtmlMin(_htmlNumber(value).toString());
  factory HtmlMin.date(DateTime value) => HtmlMin(_htmlDate(value));
}
