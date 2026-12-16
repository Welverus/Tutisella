part of '../attributes.dart';

final class HtmlAsync extends HtmlAttributeValue {
  const HtmlAsync(bool super.value) : super._();
  static const yes = HtmlAsync(true);
  static const no = HtmlAsync(false);
}
