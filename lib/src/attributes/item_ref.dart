part of '../attributes.dart';

final class HtmlItemRef extends HtmlAttributeValue {
  const HtmlItemRef(String super.value) : super._();
  factory HtmlItemRef.tokens(List<String> values) =>
      HtmlItemRef(_htmlTokens(values));
}
