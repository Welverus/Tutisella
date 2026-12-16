part of '../attributes.dart';

final class HtmlAutoCorrect extends HtmlAttributeValue {
  const HtmlAutoCorrect._(super.value) : super._();
  static const off = HtmlAutoCorrect._("off");
  static const on = HtmlAutoCorrect._("on");
}
