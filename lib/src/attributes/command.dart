part of '../attributes.dart';

final class HtmlCommand extends HtmlAttributeValue {
  const HtmlCommand(String super.value) : super._();
  static const close = HtmlCommand("close");
  static const hidePopover = HtmlCommand("hide-popover");
  static const requestClose = HtmlCommand("request-close");
  static const showModal = HtmlCommand("show-modal");
  static const showPopover = HtmlCommand("show-popover");
  static const togglePopover = HtmlCommand("toggle-popover");
}
