part of '../attributes.dart';

final class HtmlAriaSort extends HtmlAttributeValue {
  const HtmlAriaSort._(super.value) : super._();
  static const ascending = HtmlAriaSort._("ascending");
  static const descending = HtmlAriaSort._("descending");
  static const none = HtmlAriaSort._("none");
  static const other = HtmlAriaSort._("other");
}
