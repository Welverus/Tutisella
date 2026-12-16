part of '../attributes.dart';

final class HtmlNoValidate extends HtmlAttributeValue {
  const HtmlNoValidate(bool super.value) : super._();
  static const yes = HtmlNoValidate(true);
  static const no = HtmlNoValidate(false);
}
