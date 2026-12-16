part of '../attributes.dart';

final class HtmlCompact extends HtmlAttributeValue {
  const HtmlCompact(bool super.value) : super._();
  static const yes = HtmlCompact(true);
  static const no = HtmlCompact(false);
}
