part of '../attributes.dart';

final class HtmlSpellcheck extends HtmlAttributeValue {
  const HtmlSpellcheck._(super.value) : super._();
  static const falseValue = HtmlSpellcheck._("false");
  static const trueValue = HtmlSpellcheck._("true");
  factory HtmlSpellcheck.fromBool(bool value) => value ? trueValue : falseValue;
}
