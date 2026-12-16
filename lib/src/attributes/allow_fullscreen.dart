part of '../attributes.dart';

final class HtmlAllowFullscreen extends HtmlAttributeValue {
  const HtmlAllowFullscreen(bool super.value) : super._();
  static const yes = HtmlAllowFullscreen(true);
  static const no = HtmlAllowFullscreen(false);
}
