part of '../attributes.dart';

final class HtmlAriaColCount extends HtmlAttributeValue {
  HtmlAriaColCount(int value) : super._(_htmlNumber(value, min: -1));
  HtmlAriaColCount.number(int value) : this(value);
}
