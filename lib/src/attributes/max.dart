part of '../attributes.dart';

final class HtmlMax extends HtmlAttributeValue {
  const HtmlMax(String super.value) : super._();
  factory HtmlMax.number(num value) => HtmlMax(_htmlNumber(value).toString());
  factory HtmlMax.date(DateTime value) => HtmlMax(_htmlDate(value));
}
