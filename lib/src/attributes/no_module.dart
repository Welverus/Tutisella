part of '../attributes.dart';

final class HtmlNoModule extends HtmlAttributeValue {
  const HtmlNoModule(bool super.value) : super._();
  static const yes = HtmlNoModule(true);
  static const no = HtmlNoModule(false);
}
