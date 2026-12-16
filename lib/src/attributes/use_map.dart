part of '../attributes.dart';

final class HtmlUseMap extends HtmlAttributeValue {
  const HtmlUseMap(String super.value) : super._();
  const HtmlUseMap.url(String value) : this(value);
  factory HtmlUseMap.uri(Uri value) => HtmlUseMap(value.toString());
}
