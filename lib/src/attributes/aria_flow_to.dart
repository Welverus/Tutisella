part of '../attributes.dart';

final class HtmlAriaFlowTo extends HtmlAttributeValue {
  const HtmlAriaFlowTo(String super.value) : super._();
  factory HtmlAriaFlowTo.tokens(List<String> values) =>
      HtmlAriaFlowTo(_htmlTokens(values));
}
