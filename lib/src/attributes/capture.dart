part of '../attributes.dart';

final class HtmlCapture extends HtmlAttributeValue {
  const HtmlCapture(String super.value) : super._();
  static const environment = HtmlCapture("environment");
  static const user = HtmlCapture("user");
}
