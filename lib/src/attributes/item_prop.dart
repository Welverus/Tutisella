part of '../attributes.dart';

final class HtmlItemProp extends HtmlAttributeValue {
  const HtmlItemProp(String super.value) : super._();
  factory HtmlItemProp.tokens(List<String> values) =>
      HtmlItemProp(_htmlTokens(values));
}
