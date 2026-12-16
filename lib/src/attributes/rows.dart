part of '../attributes.dart';

final class HtmlRows extends HtmlAttributeValue {
  HtmlRows(int value) : super._(_htmlNumber(value, min: 1));
  HtmlRows.number(int value) : this(value);
}
