part of '../attributes.dart';

final class HtmlProfile extends HtmlAttributeValue {
  const HtmlProfile(String super.value) : super._();
  const HtmlProfile.url(String value) : this(value);
  factory HtmlProfile.uri(Uri value) => HtmlProfile(value.toString());
}
