part of '../attributes.dart';

final class HtmlNoShade extends HtmlAttributeValue {
  const HtmlNoShade(bool super.value) : super._();
  static const yes = HtmlNoShade(true);
  static const no = HtmlNoShade(false);
}
