part of '../attributes.dart';

final class HtmlFormAction extends HtmlAttributeValue {
  const HtmlFormAction(String super.value) : super._();
  const HtmlFormAction.url(String value) : this(value);
  factory HtmlFormAction.uri(Uri value) => HtmlFormAction(value.toString());
}
