part of '../attributes.dart';

final class HtmlAriaSetSize extends HtmlAttributeValue {
  HtmlAriaSetSize(int value) : super._(_htmlNumber(value, min: -1));
  HtmlAriaSetSize.number(int value) : this(value);
}
