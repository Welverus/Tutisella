part of '../attributes.dart';

final class HtmlChecked extends HtmlAttributeValue {
  const HtmlChecked(bool super.value) : super._();
  static const yes = HtmlChecked(true);
  static const no = HtmlChecked(false);
}
