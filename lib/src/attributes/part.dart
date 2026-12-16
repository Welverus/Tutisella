part of '../attributes.dart';

final class HtmlPart extends HtmlAttributeValue {
  const HtmlPart(String super.value) : super._();
  factory HtmlPart.tokens(List<String> values) => HtmlPart(_htmlTokens(values));
}
