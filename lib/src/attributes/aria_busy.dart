part of '../attributes.dart';

final class HtmlAriaBusy extends HtmlAttributeValue {
  const HtmlAriaBusy._(super.value) : super._();
  static const falseValue = HtmlAriaBusy._("false");
  static const trueValue = HtmlAriaBusy._("true");
  factory HtmlAriaBusy.fromBool(bool value) => value ? trueValue : falseValue;
}
