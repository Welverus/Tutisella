part of '../attributes.dart';

final class HtmlDownload extends HtmlAttributeValue {
  const HtmlDownload(String super.filename) : super._();
  const HtmlDownload._(super.value) : super._();
  static const yes = HtmlDownload._(true);
  static const no = HtmlDownload._(false);
}
