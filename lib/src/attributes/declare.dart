part of '../attributes.dart';

final class HtmlDeclare extends HtmlAttributeValue {
  const HtmlDeclare(bool super.value) : super._();
  static const yes = HtmlDeclare(true);
  static const no = HtmlDeclare(false);
}
