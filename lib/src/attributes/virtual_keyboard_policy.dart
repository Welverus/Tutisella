part of '../attributes.dart';

final class HtmlVirtualKeyboardPolicy extends HtmlAttributeValue {
  const HtmlVirtualKeyboardPolicy._(super.value) : super._();
  static const auto = HtmlVirtualKeyboardPolicy._("auto");
  static const manual = HtmlVirtualKeyboardPolicy._("manual");
}
