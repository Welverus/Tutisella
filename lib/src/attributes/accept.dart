part of '../attributes.dart';

final class HtmlAccept extends HtmlAttributeValue {
  const HtmlAccept(String super.value) : super._();
  factory HtmlAccept.types(List<String> values) =>
      HtmlAccept(values.map(_htmlToken).join(", "));
}
