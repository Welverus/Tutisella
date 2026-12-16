part of '../attributes.dart';

final class HtmlAriaRowCount extends HtmlAttributeValue {
  HtmlAriaRowCount(int value) : super._(_htmlNumber(value, min: -1));
  HtmlAriaRowCount.number(int value) : this(value);
}
