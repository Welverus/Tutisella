part of '../attributes.dart';

final class HtmlIsMap extends HtmlAttributeValue {
  const HtmlIsMap(bool super.value) : super._();
  static const yes = HtmlIsMap(true);
  static const no = HtmlIsMap(false);
}
