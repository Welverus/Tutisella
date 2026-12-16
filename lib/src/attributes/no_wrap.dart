part of '../attributes.dart';

final class HtmlNoWrap extends HtmlAttributeValue {
  const HtmlNoWrap(bool super.value) : super._();
  static const yes = HtmlNoWrap(true);
  static const no = HtmlNoWrap(false);
}
