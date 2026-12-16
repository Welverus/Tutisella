part of '../attributes.dart';

final class HtmlAriaControls extends HtmlAttributeValue {
  const HtmlAriaControls(String super.value) : super._();
  factory HtmlAriaControls.tokens(List<String> values) =>
      HtmlAriaControls(_htmlTokens(values));
}
