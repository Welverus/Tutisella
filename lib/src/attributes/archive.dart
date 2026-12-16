part of '../attributes.dart';

final class HtmlArchive extends HtmlAttributeValue {
  const HtmlArchive(String super.value) : super._();
  factory HtmlArchive.tokens(List<String> values) =>
      HtmlArchive(_htmlTokens(values));
}
