part of '../attributes.dart';

final class HtmlHeadingReset extends HtmlAttributeValue {
  const HtmlHeadingReset(bool super.value) : super._();
  static const yes = HtmlHeadingReset(true);
  static const no = HtmlHeadingReset(false);
}
