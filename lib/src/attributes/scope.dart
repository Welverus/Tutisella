part of '../attributes.dart';

final class HtmlScope extends HtmlAttributeValue {
  const HtmlScope._(super.value) : super._();
  static const col = HtmlScope._("col");
  static const colgroup = HtmlScope._("colgroup");
  static const row = HtmlScope._("row");
  static const rowgroup = HtmlScope._("rowgroup");
}
