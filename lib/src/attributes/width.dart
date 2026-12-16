part of '../attributes.dart';

final class HtmlWidth extends HtmlAttributeValue {
  HtmlWidth(int value) : super._(_htmlNumber(value, min: 0));
  HtmlWidth.number(int value) : this(value);
}
