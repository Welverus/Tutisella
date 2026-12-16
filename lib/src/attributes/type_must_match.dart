part of '../attributes.dart';

final class HtmlTypeMustMatch extends HtmlAttributeValue {
  const HtmlTypeMustMatch(bool super.value) : super._();
  static const yes = HtmlTypeMustMatch(true);
  static const no = HtmlTypeMustMatch(false);
}
