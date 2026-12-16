part of '../attributes.dart';

final class HtmlHigh extends HtmlAttributeValue {
  HtmlHigh(num value) : super._(_htmlNumber(value));
  HtmlHigh.number(num value) : this(value);
}
