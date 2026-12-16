part of '../attributes.dart';

final class HtmlPopover extends HtmlAttributeValue {
  const HtmlPopover._(super.value) : super._();
  static const auto = HtmlPopover._("auto");
  static const hint = HtmlPopover._("hint");
  static const manual = HtmlPopover._("manual");
}
