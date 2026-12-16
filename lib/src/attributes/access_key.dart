part of '../attributes.dart';

final class HtmlAccessKey extends HtmlAttributeValue {
  const HtmlAccessKey(String super.value) : super._();
  factory HtmlAccessKey.tokens(List<String> values) =>
      HtmlAccessKey(_htmlTokens(values));
}
