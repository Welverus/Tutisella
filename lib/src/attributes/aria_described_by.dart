part of '../attributes.dart';

final class HtmlAriaDescribedBy extends HtmlAttributeValue {
  const HtmlAriaDescribedBy(String super.value) : super._();
  factory HtmlAriaDescribedBy.tokens(List<String> values) =>
      HtmlAriaDescribedBy(_htmlTokens(values));
}
