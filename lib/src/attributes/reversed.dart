part of '../attributes.dart';

final class HtmlReversed extends HtmlAttributeValue {
  const HtmlReversed(bool super.value) : super._();
  static const yes = HtmlReversed(true);
  static const no = HtmlReversed(false);
}
