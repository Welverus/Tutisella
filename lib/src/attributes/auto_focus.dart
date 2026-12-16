part of '../attributes.dart';

final class HtmlAutoFocus extends HtmlAttributeValue {
  const HtmlAutoFocus(bool super.value) : super._();
  static const yes = HtmlAutoFocus(true);
  static const no = HtmlAutoFocus(false);
}
