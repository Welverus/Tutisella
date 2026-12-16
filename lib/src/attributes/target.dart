part of '../attributes.dart';

final class HtmlTarget extends HtmlAttributeValue {
  const HtmlTarget(String super.value) : super._();
  static const blank = HtmlTarget("_blank");
  static const parent = HtmlTarget("_parent");
  static const self = HtmlTarget("_self");
  static const top = HtmlTarget("_top");
}
