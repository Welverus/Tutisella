part of '../attributes.dart';

final class HtmlHeaders extends HtmlAttributeValue {
  const HtmlHeaders(String super.value) : super._();
  factory HtmlHeaders.tokens(List<String> values) =>
      HtmlHeaders(_htmlTokens(values));
}
