part of '../attributes.dart';

final class HtmlShadowRootClonable extends HtmlAttributeValue {
  const HtmlShadowRootClonable(bool super.value) : super._();
  static const yes = HtmlShadowRootClonable(true);
  static const no = HtmlShadowRootClonable(false);
}
