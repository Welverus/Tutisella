part of '../attributes.dart';

final class HtmlSelected extends HtmlAttributeValue {
  const HtmlSelected(bool super.value) : super._();
  static const yes = HtmlSelected(true);
  static const no = HtmlSelected(false);
}
