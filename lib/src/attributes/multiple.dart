part of '../attributes.dart';

final class HtmlMultiple extends HtmlAttributeValue {
  const HtmlMultiple(bool super.value) : super._();
  static const yes = HtmlMultiple(true);
  static const no = HtmlMultiple(false);
}
