part of '../attributes.dart';

final class HtmlWritingSuggestions extends HtmlAttributeValue {
  const HtmlWritingSuggestions._(super.value) : super._();
  static const falseValue = HtmlWritingSuggestions._("false");
  static const trueValue = HtmlWritingSuggestions._("true");
  factory HtmlWritingSuggestions.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
