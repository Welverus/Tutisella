part of '../attributes.dart';

final class HtmlPopoverTargetAction extends HtmlAttributeValue {
  const HtmlPopoverTargetAction._(super.value) : super._();
  static const hide = HtmlPopoverTargetAction._("hide");
  static const show = HtmlPopoverTargetAction._("show");
  static const toggle = HtmlPopoverTargetAction._("toggle");
}
