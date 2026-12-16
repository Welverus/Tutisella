part of '../attributes.dart';

final class HtmlManifest extends HtmlAttributeValue {
  const HtmlManifest(String super.value) : super._();
  const HtmlManifest.url(String value) : this(value);
  factory HtmlManifest.uri(Uri value) => HtmlManifest(value.toString());
}
