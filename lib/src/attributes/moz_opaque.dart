part of '../attributes.dart';

final class HtmlMozOpaque extends HtmlAttributeValue {
  const HtmlMozOpaque(bool super.value) : super._();
  static const yes = HtmlMozOpaque(true);
  static const no = HtmlMozOpaque(false);
}
