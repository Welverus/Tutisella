part of '../attributes.dart';

final class HtmlAriaOwns extends HtmlAttributeValue {
  const HtmlAriaOwns(String super.value) : super._();
  factory HtmlAriaOwns.tokens(List<String> values) =>
      HtmlAriaOwns(_htmlTokens(values));
}
