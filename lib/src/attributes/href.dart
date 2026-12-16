part of '../attributes.dart';

final class HtmlHref extends HtmlAttributeValue {
  const HtmlHref(String super.value) : super._();
  const HtmlHref.url(String value) : this(value);
  factory HtmlHref.uri(Uri value) => HtmlHref(value.toString());
}
