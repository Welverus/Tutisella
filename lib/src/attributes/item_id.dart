part of '../attributes.dart';

final class HtmlItemId extends HtmlAttributeValue {
  const HtmlItemId(String super.value) : super._();
  const HtmlItemId.url(String value) : this(value);
  factory HtmlItemId.uri(Uri value) => HtmlItemId(value.toString());
}
