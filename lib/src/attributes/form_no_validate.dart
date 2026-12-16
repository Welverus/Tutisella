part of '../attributes.dart';

final class HtmlFormNoValidate extends HtmlAttributeValue {
  const HtmlFormNoValidate(bool super.value) : super._();
  static const yes = HtmlFormNoValidate(true);
  static const no = HtmlFormNoValidate(false);
}
