part of '../attributes.dart';

final class HtmlDir extends HtmlAttributeValue {
  const HtmlDir._(super.value) : super._();
  static const auto = HtmlDir._("auto");
  static const ltr = HtmlDir._("ltr");
  static const rtl = HtmlDir._("rtl");
}
