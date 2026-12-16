part of '../attributes.dart';

final class HtmlAriaLabelledBy extends HtmlAttributeValue {
  const HtmlAriaLabelledBy(String super.value) : super._();
  factory HtmlAriaLabelledBy.tokens(List<String> values) =>
      HtmlAriaLabelledBy(_htmlTokens(values));
}
