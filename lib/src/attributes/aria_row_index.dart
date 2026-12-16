part of '../attributes.dart';

final class HtmlAriaRowIndex extends HtmlAttributeValue {
  HtmlAriaRowIndex(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaRowIndex.number(int value) : this(value);
}
