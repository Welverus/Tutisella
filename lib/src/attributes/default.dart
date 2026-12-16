part of '../attributes.dart';

final class HtmlDefault extends HtmlAttributeValue {
  const HtmlDefault(bool super.value) : super._();
  static const yes = HtmlDefault(true);
  static const no = HtmlDefault(false);
}
