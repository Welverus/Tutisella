part of '../attributes.dart';

final class HtmlDraggable extends HtmlAttributeValue {
  const HtmlDraggable._(super.value) : super._();
  static const falseValue = HtmlDraggable._("false");
  static const trueValue = HtmlDraggable._("true");
  factory HtmlDraggable.fromBool(bool value) => value ? trueValue : falseValue;
}
