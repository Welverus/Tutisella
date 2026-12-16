part of '../attributes.dart';

final class HtmlPing extends HtmlAttributeValue {
  const HtmlPing(String super.value) : super._();
  factory HtmlPing.tokens(List<String> values) => HtmlPing(_htmlTokens(values));
}
