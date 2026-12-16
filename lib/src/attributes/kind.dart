part of '../attributes.dart';

final class HtmlKind extends HtmlAttributeValue {
  const HtmlKind._(super.value) : super._();
  static const captions = HtmlKind._("captions");
  static const chapters = HtmlKind._("chapters");
  static const descriptions = HtmlKind._("descriptions");
  static const metadata = HtmlKind._("metadata");
  static const subtitles = HtmlKind._("subtitles");
}
