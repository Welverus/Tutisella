part of '../attributes.dart';

final class HtmlCols extends HtmlAttributeValue {
  HtmlCols(int value) : super._(_htmlNumber(value, min: 1));
  HtmlCols.number(int value) : this(value);
}
