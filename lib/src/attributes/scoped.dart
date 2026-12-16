part of '../attributes.dart';

final class HtmlScoped extends HtmlAttributeValue {
  const HtmlScoped(bool super.value) : super._();
  static const yes = HtmlScoped(true);
  static const no = HtmlScoped(false);
}
