part of '../attributes.dart';

final class HtmlItemType extends HtmlAttributeValue {
  const HtmlItemType(String super.value) : super._();
  factory HtmlItemType.tokens(List<String> values) =>
      HtmlItemType(_htmlTokens(values));
}
