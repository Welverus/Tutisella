part of '../attributes.dart';

final class HtmlColorSpace extends HtmlAttributeValue {
  const HtmlColorSpace._(super.value) : super._();
  static const displayP3 = HtmlColorSpace._("display-p3");
  static const limitedSrgb = HtmlColorSpace._("limited-srgb");
}
