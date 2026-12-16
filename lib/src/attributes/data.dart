part of '../attributes.dart';

final class HtmlData extends HtmlAttributeValue {
  const HtmlData(String super.value) : super._();
  const HtmlData.url(String value) : this(value);
  factory HtmlData.uri(Uri value) => HtmlData(value.toString());
}
