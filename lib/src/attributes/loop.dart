part of '../attributes.dart';

final class HtmlLoop extends HtmlAttributeValue {
  const HtmlLoop(bool super.value) : super._();
  static const yes = HtmlLoop(true);
  static const no = HtmlLoop(false);
}
