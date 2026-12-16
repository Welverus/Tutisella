part of '../attributes.dart';

final class HtmlRequired extends HtmlAttributeValue {
  const HtmlRequired(bool super.value) : super._();
  static const yes = HtmlRequired(true);
  static const no = HtmlRequired(false);
}
