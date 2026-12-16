part of '../attributes.dart';

final class HtmlAriaDetails extends HtmlAttributeValue {
  const HtmlAriaDetails(String super.value) : super._();
  factory HtmlAriaDetails.tokens(List<String> values) =>
      HtmlAriaDetails(_htmlTokens(values));
}
