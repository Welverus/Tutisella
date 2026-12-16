part of '../attributes.dart';

final class HtmlCite extends HtmlAttributeValue {
  const HtmlCite(String super.value) : super._();
  const HtmlCite.url(String value) : this(value);
  factory HtmlCite.uri(Uri value) => HtmlCite(value.toString());
}
