part of '../attributes.dart';

final class HtmlAlpha extends HtmlAttributeValue {
  const HtmlAlpha(bool super.value) : super._();
  static const yes = HtmlAlpha(true);
  static const no = HtmlAlpha(false);
}
