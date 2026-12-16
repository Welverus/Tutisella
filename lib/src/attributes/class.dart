part of '../attributes.dart';

final class HtmlClass extends HtmlAttributeValue {
  const HtmlClass(String super.value) : super._();
  factory HtmlClass.tokens(List<String> values) =>
      HtmlClass(_htmlTokens(values));
}
