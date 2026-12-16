part of '../attributes.dart';

final class HtmlOpen extends HtmlAttributeValue {
  const HtmlOpen(bool super.value) : super._();
  static const yes = HtmlOpen(true);
  static const no = HtmlOpen(false);
}
