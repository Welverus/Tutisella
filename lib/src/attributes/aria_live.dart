part of '../attributes.dart';

final class HtmlAriaLive extends HtmlAttributeValue {
  const HtmlAriaLive._(super.value) : super._();
  static const assertive = HtmlAriaLive._("assertive");
  static const off = HtmlAriaLive._("off");
  static const polite = HtmlAriaLive._("polite");
}
