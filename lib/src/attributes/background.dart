part of '../attributes.dart';

final class HtmlBackground extends HtmlAttributeValue {
  const HtmlBackground(String super.value) : super._();
  const HtmlBackground.url(String value) : this(value);
  factory HtmlBackground.uri(Uri value) => HtmlBackground(value.toString());
}
