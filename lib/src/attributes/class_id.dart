part of '../attributes.dart';

final class HtmlClassId extends HtmlAttributeValue {
  const HtmlClassId(String super.value) : super._();
  const HtmlClassId.url(String value) : this(value);
  factory HtmlClassId.uri(Uri value) => HtmlClassId(value.toString());
}
