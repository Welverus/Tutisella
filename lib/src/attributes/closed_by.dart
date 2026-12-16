part of '../attributes.dart';

final class HtmlClosedBy extends HtmlAttributeValue {
  const HtmlClosedBy._(super.value) : super._();
  static const any = HtmlClosedBy._("any");
  static const closerequest = HtmlClosedBy._("closerequest");
  static const none = HtmlClosedBy._("none");
}
