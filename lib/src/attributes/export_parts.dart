part of '../attributes.dart';

final class HtmlExportParts extends HtmlAttributeValue {
  const HtmlExportParts(String super.value) : super._();
  factory HtmlExportParts.tokens(List<String> values) =>
      HtmlExportParts(_htmlTokens(values));
}
