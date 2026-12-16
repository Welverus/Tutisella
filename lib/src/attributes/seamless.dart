part of '../attributes.dart';

final class HtmlSeamless extends HtmlAttributeValue {
  const HtmlSeamless(bool super.value) : super._();
  static const yes = HtmlSeamless(true);
  static const no = HtmlSeamless(false);
}
