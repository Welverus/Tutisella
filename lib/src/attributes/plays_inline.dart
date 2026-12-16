part of '../attributes.dart';

final class HtmlPlaysInline extends HtmlAttributeValue {
  const HtmlPlaysInline(bool super.value) : super._();
  static const yes = HtmlPlaysInline(true);
  static const no = HtmlPlaysInline(false);
}
