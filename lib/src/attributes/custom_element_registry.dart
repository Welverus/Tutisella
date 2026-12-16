part of '../attributes.dart';

final class HtmlCustomElementRegistry extends HtmlAttributeValue {
  const HtmlCustomElementRegistry(bool super.value) : super._();
  static const yes = HtmlCustomElementRegistry(true);
  static const no = HtmlCustomElementRegistry(false);
}
