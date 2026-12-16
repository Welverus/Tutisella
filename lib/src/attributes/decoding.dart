part of '../attributes.dart';

final class HtmlDecoding extends HtmlAttributeValue {
  const HtmlDecoding._(super.value) : super._();
  static const async = HtmlDecoding._("async");
  static const auto = HtmlDecoding._("auto");
  static const sync = HtmlDecoding._("sync");
}
