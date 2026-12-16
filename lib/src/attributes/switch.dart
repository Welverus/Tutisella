part of '../attributes.dart';

final class HtmlSwitch extends HtmlAttributeValue {
  const HtmlSwitch(bool super.value) : super._();
  static const yes = HtmlSwitch(true);
  static const no = HtmlSwitch(false);
}
