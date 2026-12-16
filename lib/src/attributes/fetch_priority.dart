part of '../attributes.dart';

final class HtmlFetchPriority extends HtmlAttributeValue {
  const HtmlFetchPriority._(super.value) : super._();
  static const auto = HtmlFetchPriority._("auto");
  static const high = HtmlFetchPriority._("high");
  static const low = HtmlFetchPriority._("low");
}
