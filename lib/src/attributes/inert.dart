part of '../attributes.dart';

final class HtmlInert extends HtmlAttributeValue {
  const HtmlInert(bool super.value) : super._();
  static const yes = HtmlInert(true);
  static const no = HtmlInert(false);
}
