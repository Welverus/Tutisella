part of '../attributes.dart';

final class HtmlAction extends HtmlAttributeValue {
  const HtmlAction(String super.value) : super._();
  const HtmlAction.url(String value) : this(value);
  factory HtmlAction.uri(Uri value) => HtmlAction(value.toString());
}
