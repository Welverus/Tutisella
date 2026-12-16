part of '../attributes.dart';

final class HtmlDisabled extends HtmlAttributeValue {
  const HtmlDisabled(bool super.value) : super._();
  static const yes = HtmlDisabled(true);
  static const no = HtmlDisabled(false);
}
