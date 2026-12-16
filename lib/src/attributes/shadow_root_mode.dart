part of '../attributes.dart';

final class HtmlShadowRootMode extends HtmlAttributeValue {
  const HtmlShadowRootMode._(super.value) : super._();
  static const closed = HtmlShadowRootMode._("closed");
  static const open = HtmlShadowRootMode._("open");
}
