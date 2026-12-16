part of '../attributes.dart';

final class HtmlMuted extends HtmlAttributeValue {
  const HtmlMuted(bool super.value) : super._();
  static const yes = HtmlMuted(true);
  static const no = HtmlMuted(false);
}
