part of '../attributes.dart';

final class HtmlAriaColIndex extends HtmlAttributeValue {
  HtmlAriaColIndex(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaColIndex.number(int value) : this(value);
}
