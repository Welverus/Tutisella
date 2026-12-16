part of '../attributes.dart';

final class HtmlDefer extends HtmlAttributeValue {
  const HtmlDefer(bool super.value) : super._();
  static const yes = HtmlDefer(true);
  static const no = HtmlDefer(false);
}
