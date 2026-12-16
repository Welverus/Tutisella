part of '../attributes.dart';

final class HtmlPoster extends HtmlAttributeValue {
  const HtmlPoster(String super.value) : super._();
  const HtmlPoster.url(String value) : this(value);
  factory HtmlPoster.uri(Uri value) => HtmlPoster(value.toString());
}
