part of '../attributes.dart';

final class HtmlCodebase extends HtmlAttributeValue {
  const HtmlCodebase(String super.value) : super._();
  const HtmlCodebase.url(String value) : this(value);
  factory HtmlCodebase.uri(Uri value) => HtmlCodebase(value.toString());
}
