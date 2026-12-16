part of '../attributes.dart';

final class HtmlBottomMargin extends HtmlAttributeValue {
  HtmlBottomMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlBottomMargin.number(int value) : this(value);
}
