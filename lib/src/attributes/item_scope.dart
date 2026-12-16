part of '../attributes.dart';

final class HtmlItemScope extends HtmlAttributeValue {
  const HtmlItemScope(bool super.value) : super._();
  static const yes = HtmlItemScope(true);
  static const no = HtmlItemScope(false);
}
