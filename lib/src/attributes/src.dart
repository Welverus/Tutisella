part of '../attributes.dart';

final class HtmlSrc extends HtmlAttributeValue {
  const HtmlSrc(String super.value) : super._();
  const HtmlSrc.url(String value) : this(value);
  factory HtmlSrc.uri(Uri value) => HtmlSrc(value.toString());
}
