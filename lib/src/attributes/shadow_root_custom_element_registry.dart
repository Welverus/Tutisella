part of '../attributes.dart';

final class HtmlShadowRootCustomElementRegistry extends HtmlAttributeValue {
  const HtmlShadowRootCustomElementRegistry(bool super.value) : super._();
  static const yes = HtmlShadowRootCustomElementRegistry(true);
  static const no = HtmlShadowRootCustomElementRegistry(false);
}
