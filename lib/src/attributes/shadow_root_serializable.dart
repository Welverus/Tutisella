part of '../attributes.dart';

final class HtmlShadowRootSerializable extends HtmlAttributeValue {
  const HtmlShadowRootSerializable(bool super.value) : super._();
  static const yes = HtmlShadowRootSerializable(true);
  static const no = HtmlShadowRootSerializable(false);
}
