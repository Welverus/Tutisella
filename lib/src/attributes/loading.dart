part of '../attributes.dart';

final class HtmlLoading extends HtmlAttributeValue {
  const HtmlLoading._(super.value) : super._();
  static const eager = HtmlLoading._("eager");
  static const lazy = HtmlLoading._("lazy");
}
