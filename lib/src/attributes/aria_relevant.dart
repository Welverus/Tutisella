part of '../attributes.dart';

final class HtmlAriaRelevant extends HtmlAttributeValue {
  const HtmlAriaRelevant._(super.value) : super._();
  static const additions = HtmlAriaRelevant._("additions");
  static const additionsText = HtmlAriaRelevant._("additions text");
  static const all = HtmlAriaRelevant._("all");
  static const removals = HtmlAriaRelevant._("removals");
  static const text = HtmlAriaRelevant._("text");
  factory HtmlAriaRelevant.combine(List<HtmlAriaRelevant> values) =>
      HtmlAriaRelevant._(
        values.map((value) => value.value.toString()).join(" "),
      );
}
