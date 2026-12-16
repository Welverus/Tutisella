part of '../attributes.dart';

final class HtmlHttpEquiv extends HtmlAttributeValue {
  const HtmlHttpEquiv(String super.value) : super._();
  static const contentSecurityPolicy = HtmlHttpEquiv("content-security-policy");
  static const contentType = HtmlHttpEquiv("content-type");
  static const defaultStyle = HtmlHttpEquiv("default-style");
  static const refresh = HtmlHttpEquiv("refresh");
  static const xUaCompatible = HtmlHttpEquiv("x-ua-compatible");
}
