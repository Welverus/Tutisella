part of '../attributes.dart';

final class HtmlStart extends HtmlAttributeValue {
  HtmlStart(int value) : super._(_htmlNumber(value));
  HtmlStart.number(int value) : this(value);
}
