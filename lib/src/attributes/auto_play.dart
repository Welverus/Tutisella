part of '../attributes.dart';

final class HtmlAutoPlay extends HtmlAttributeValue {
  const HtmlAutoPlay(bool super.value) : super._();
  static const yes = HtmlAutoPlay(true);
  static const no = HtmlAutoPlay(false);
}
