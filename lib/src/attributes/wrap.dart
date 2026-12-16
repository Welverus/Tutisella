part of '../attributes.dart';

final class HtmlWrap extends HtmlAttributeValue {
  const HtmlWrap._(super.value) : super._();
  static const hard = HtmlWrap._("hard");
  static const soft = HtmlWrap._("soft");
}
