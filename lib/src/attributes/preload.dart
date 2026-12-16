part of '../attributes.dart';

final class HtmlPreload extends HtmlAttributeValue {
  const HtmlPreload._(super.value) : super._();
  static const auto = HtmlPreload._("auto");
  static const metadata = HtmlPreload._("metadata");
  static const none = HtmlPreload._("none");
}
